#!/usr/bin/env python3
"""Install the pinned Voxel Tools GDExtension release into the prototype project.

The release is resolved through GitHub's API so the script does not guess or
hard-code an asset download URL. It checks the official release digest against
a pinned SHA-256 and independently hashes the downloaded bytes before
installing the native libraries needed by Linux CI and Android ARM64 export.
"""
from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import sys
import tempfile
import urllib.error
import urllib.request
import zipfile
from pathlib import Path, PurePosixPath

REPOSITORY = "Zylann/godot_voxel"
RELEASE_TAG = "v1.7x"
EXPECTED_ARCHIVE_SHA256 = "600737572a5e25541ba6f503e842a3717ba19afafa5474510a6ceff995a1d2d8"
USER_AGENT = "DeepstarFoundry-Prototype-Setup/1.0"
PLUGIN_RELATIVE_PATH = PurePosixPath("addons/zylann.voxel")
MARKER_NAME = ".deepstar_voxel_tools_version"


def github_json(url: str) -> dict:
    request = urllib.request.Request(
        url,
        headers={
            "Accept": "application/vnd.github+json",
            "User-Agent": USER_AGENT,
            "X-GitHub-Api-Version": "2022-11-28",
        },
    )
    with urllib.request.urlopen(request, timeout=60) as response:
        return json.load(response)


def resolve_release_asset() -> tuple[str, str]:
    url = f"https://api.github.com/repos/{REPOSITORY}/releases/tags/{RELEASE_TAG}"
    release = github_json(url)
    assets = release.get("assets", [])
    archives = [
        asset for asset in assets
        if str(asset.get("name", "")).lower().endswith(".zip")
        and asset.get("browser_download_url")
    ]

    if not archives:
        names = ", ".join(str(asset.get("name", "")) for asset in assets) or "(no binary assets)"
        raise RuntimeError(
            f"No ZIP asset found in {REPOSITORY} release {RELEASE_TAG}. "
            f"Assets reported by GitHub: {names}"
        )

    # Prefer the explicitly named GDExtension archive. If the release has only
    # one ZIP, use it; fail rather than selecting an ambiguous archive.
    named = [
        asset for asset in archives
        if "extension" in str(asset.get("name", "")).lower()
    ]
    candidates = named if named else archives
    if len(candidates) != 1:
        names = ", ".join(str(asset.get("name", "")) for asset in candidates)
        raise RuntimeError(
            f"Ambiguous Voxel Tools release archives: {names}. "
            "Update the installer only after inspecting the official release."
        )

    asset = candidates[0]
    expected_release_digest = f"sha256:{EXPECTED_ARCHIVE_SHA256}"
    advertised_digest = str(asset.get("digest", "")).lower()
    if advertised_digest != expected_release_digest:
        raise RuntimeError(
            "Voxel Tools release metadata digest does not match the pinned official digest. "
            f"Expected {expected_release_digest}, received {advertised_digest or '(missing)' }."
        )
    return str(asset["name"]), str(asset["browser_download_url"])


def download_asset(url: str, destination: Path) -> str:
    request = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    digest = hashlib.sha256()
    with urllib.request.urlopen(request, timeout=180) as response, destination.open("wb") as output:
        while True:
            chunk = response.read(1024 * 1024)
            if not chunk:
                break
            output.write(chunk)
            digest.update(chunk)
    return digest.hexdigest()


def locate_plugin_prefix(archive: zipfile.ZipFile) -> str:
    candidates = []
    for item in archive.infolist():
        path = PurePosixPath(item.filename)
        parts = path.parts
        for index in range(len(parts) - 2):
            if parts[index:index + 2] == ("addons", "zylann.voxel"):
                if parts[index + 2] == "voxel.gdextension":
                    candidates.append("/".join(parts[:index + 2]))
                    break
    unique = sorted(set(candidates))
    if len(unique) != 1:
        raise RuntimeError(
            "Could not uniquely locate addons/zylann.voxel/voxel.gdextension "
            f"inside the official package. Matches: {unique}"
        )
    return unique[0]


def install_plugin(archive_path: Path, project_directory: Path) -> None:
    target_directory = project_directory / PLUGIN_RELATIVE_PATH
    target_directory.mkdir(parents=True, exist_ok=True)

    with zipfile.ZipFile(archive_path) as archive:
        prefix = locate_plugin_prefix(archive)
        prefix_posix = PurePosixPath(prefix)
        members = [
            item for item in archive.infolist()
            if PurePosixPath(item.filename).parts[:len(prefix_posix.parts)] == prefix_posix.parts
        ]

        extracted: set[str] = set()
        for item in members:
            item_path = PurePosixPath(item.filename)
            relative_parts = item_path.parts[len(prefix_posix.parts):]
            if not relative_parts or item.is_dir():
                continue
            if any(part in ("", ".", "..") for part in relative_parts):
                raise RuntimeError(f"Unsafe path in Voxel Tools archive: {item.filename}")

            relative = Path(*relative_parts)
            output_path = target_directory / relative
            output_path.parent.mkdir(parents=True, exist_ok=True)
            with archive.open(item, "r") as source, output_path.open("wb") as output:
                shutil.copyfileobj(source, output)
            extracted.add(relative.as_posix())

    config_path = target_directory / "voxel.gdextension"
    if not config_path.is_file():
        raise RuntimeError("The extracted package does not contain voxel.gdextension.")

    config = config_path.read_text(encoding="utf-8")
    required_config_tokens = (
        "linux.debug.x86_64",
        "android.debug.arm64",
        "android.release.arm64",
    )
    missing_tokens = [token for token in required_config_tokens if token not in config]
    if missing_tokens:
        raise RuntimeError(
            "The selected release does not declare the required platform entries: "
            + ", ".join(missing_tokens)
        )

    required_libraries = (
        "bin/libvoxel.linux.editor.x86_64.so",
        "bin/libvoxel.android.editor.arm64.so",
        "bin/libvoxel.android.template_release.arm64.so",
    )
    missing_libraries = [
        library for library in required_libraries
        if not (target_directory / library).is_file()
    ]
    if missing_libraries:
        raise RuntimeError(
            "The release archive is missing required native libraries: "
            + ", ".join(missing_libraries)
        )

    (target_directory / MARKER_NAME).write_text(
        f"{REPOSITORY}@{RELEASE_TAG} sha256={EXPECTED_ARCHIVE_SHA256}\n",
        encoding="utf-8",
    )


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--project",
        type=Path,
        default=Path("prototypes/godot_android"),
        help="Godot project directory (default: prototypes/godot_android)",
    )
    parser.add_argument(
        "--force",
        action="store_true",
        help="Download and install the pinned release even if it is already present.",
    )
    arguments = parser.parse_args()

    project_directory = arguments.project.resolve()
    if not (project_directory / "project.godot").is_file():
        print(f"ERROR: no project.godot found in {project_directory}", file=sys.stderr)
        return 2

    plugin_directory = project_directory / PLUGIN_RELATIVE_PATH
    marker = plugin_directory / MARKER_NAME
    expected_marker = f"{REPOSITORY}@{RELEASE_TAG} sha256={EXPECTED_ARCHIVE_SHA256}\n"

    if not arguments.force and marker.is_file() and marker.read_text(encoding="utf-8") == expected_marker:
        print(f"Voxel Tools {RELEASE_TAG} is already installed at {plugin_directory}")
        return 0

    try:
        asset_name, asset_url = resolve_release_asset()
        print(f"Downloading official {REPOSITORY} {RELEASE_TAG} asset: {asset_name}")
        with tempfile.TemporaryDirectory(prefix="deepstar-voxel-") as temporary_directory:
            archive_path = Path(temporary_directory) / asset_name
            checksum = download_asset(asset_url, archive_path)
            print(f"Downloaded archive SHA-256: {checksum}")
            if checksum.lower() != EXPECTED_ARCHIVE_SHA256:
                raise RuntimeError(
                    "Voxel Tools archive SHA-256 does not match the pinned official release digest. "
                    f"Expected {EXPECTED_ARCHIVE_SHA256}, received {checksum}."
                )
            install_plugin(archive_path, project_directory)

        print(f"Installed Voxel Tools {RELEASE_TAG} into {plugin_directory}")
        return 0
    except (urllib.error.URLError, urllib.error.HTTPError, zipfile.BadZipFile, RuntimeError, OSError) as error:
        print(f"ERROR: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
