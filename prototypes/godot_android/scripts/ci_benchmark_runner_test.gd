extends SceneTree
## Headless tests for the automatic benchmark matrix, statistics, CSV and ZIP export.

const RUNNER_SCRIPT: Script = preload("res://scripts/benchmark_runner.gd")
const TEST_DIRECTORY: String = "user://deepstar_benchmark_ci_test"
const ZIP_PATH: String = TEST_DIRECTORY + "/test_package.zip"


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var runner: Node = RUNNER_SCRIPT.new() as Node
	root.add_child(runner)

	var matrix: Array[Dictionary] = runner.call("build_test_matrix", 20261211)
	if matrix.size() != 15:
		_fail("The benchmark matrix must contain exactly 15 configurations.")
		return

	var second_matrix: Array[Dictionary] = runner.call("build_test_matrix", 20261211)
	if matrix != second_matrix:
		_fail("A fixed seed must generate a reproducible benchmark order.")
		return

	var combinations: Dictionary = {}
	for configuration in matrix:
		var scale_value: float = float(configuration.get("scale", -1.0))
		var aa_index: int = int(configuration.get("aa_index", -1))
		if not [1.0, 0.85, 0.70].has(scale_value):
			_fail("The benchmark matrix contains an unsupported resolution scale.")
			return
		if aa_index < 0 or aa_index > 4:
			_fail("The benchmark matrix contains an unsupported AA mode.")
			return
		var key: String = "%s|%d" % [str(scale_value), aa_index]
		if combinations.has(key):
			_fail("The benchmark matrix contains a duplicate configuration.")
			return
		combinations[key] = true
	if combinations.size() != 15:
		_fail("The benchmark matrix does not cover every scale/AA combination.")
		return

	var samples: Array[float] = [1.0, 2.0, 3.0, 4.0, 5.0]
	var distribution: Dictionary = runner.call("calculate_distribution", samples)
	if int(distribution.get("samples", 0)) != 5:
		_fail("The frame-time summary reports the wrong sample count.")
		return
	if not is_equal_approx(float(distribution.get("average", 0.0)), 3.0):
		_fail("The frame-time average is incorrect.")
		return
	if not is_equal_approx(float(distribution.get("median", 0.0)), 3.0):
		_fail("The frame-time median is incorrect.")
		return
	if not is_equal_approx(float(distribution.get("p95", 0.0)), 5.0):
		_fail("The frame-time p95 percentile is incorrect.")
		return
	if not is_equal_approx(float(distribution.get("p99", 0.0)), 5.0):
		_fail("The frame-time p99 percentile is incorrect.")
		return

	var empty_samples: Array[float] = []
	var empty_distribution: Dictionary = runner.call("calculate_distribution", empty_samples)
	if int(empty_distribution.get("samples", -1)) != 0:
		_fail("An empty sample set must return a safe empty distribution.")
		return

	var sample_record: Dictionary = {
		"sequence": 1,
		"phase": "matrix",
		"resolution_3d_scale": 0.85,
		"antialiasing": "MSAA 2x",
		"frames": 300,
		"elapsed_seconds": 5.0,
		"average_fps": 60.0,
		"minimum_one_second_fps": 58.0,
		"frame_time_ms": {
			"average": 16.67,
			"median": 16.5,
			"p95": 17.2,
			"p99": 20.1,
			"maximum": 25.0
		},
		"physics_time_ms": {"average": 2.0, "p95": 2.5},
		"render_cpu_time_ms": {"average": 4.0, "p95": 4.5},
		"render_gpu_time_ms": {"average": 3.0, "p95": 3.5},
		"frame_setup_cpu_time_ms": {"average": 0.5},
		"rendered_frames": 300,
		"process_frame_callbacks": 302,
		"process_loop_rate": 60.4,
		"engine_reported_fps_at_end": 60.0,
		"gpu_time_available": true,
		"draw_calls_average": 50.0,
		"draw_calls_maximum": 55.0,
		"rendered_objects_average": 900.0,
		"video_memory_average_bytes": 60000000.0,
		"video_memory_peak_bytes": 61000000.0,
		"app_static_memory_peak_bytes": 50000000.0
	}
	var sample_rows: Array[Dictionary] = [sample_record]
	var csv: String = runner.call("build_csv", sample_rows)
	if (
		not csv.contains("average_fps")
		or not csv.contains("render_gpu_time_average_ms")
		or not csv.contains("rendered_frames")
		or not csv.contains("60.00000")
	):
		_fail("The benchmark CSV is missing the expected frame/GPU timing fields or values.")
		return

	var directory_path: String = ProjectSettings.globalize_path(TEST_DIRECTORY)
	DirAccess.make_dir_recursive_absolute(directory_path.path_join("captures"))
	var json_file: FileAccess = FileAccess.open(TEST_DIRECTORY.path_join("results.json"), FileAccess.WRITE)
	if json_file == null:
		_fail("Could not create the benchmark JSON fixture.")
		return
	json_file.store_string("{\"test\":true}")
	json_file.close()

	var csv_file: FileAccess = FileAccess.open(TEST_DIRECTORY.path_join("results.csv"), FileAccess.WRITE)
	if csv_file == null:
		_fail("Could not create the benchmark CSV fixture.")
		return
	csv_file.store_string(csv)
	csv_file.close()

	var sample_image: Image = Image.create(32, 32, false, Image.FORMAT_RGB8)
	sample_image.fill(Color(0.2, 0.4, 0.6))
	var image_error: Error = sample_image.save_png(TEST_DIRECTORY.path_join("captures/sample.png"))
	if image_error != OK:
		_fail("Could not create the lossless screenshot fixture.")
		return

	var capture_entries: Array[String] = ["captures/sample.png"]
	var package_error: Error = runner.call(
		"create_package",
		TEST_DIRECTORY,
		ZIP_PATH,
		capture_entries
	)
	if package_error != OK:
		_fail("The benchmark ZIP package could not be created.")
		return

	var reader := ZIPReader.new()
	if reader.open(ZIP_PATH) != OK:
		_fail("The created benchmark ZIP could not be opened.")
		return
	var entries: PackedStringArray = reader.get_files()
	for required_entry in ["README.txt", "results.json", "results.csv", "captures/sample.png"]:
		if not entries.has(required_entry):
			reader.close()
			_fail("The benchmark ZIP is missing " + required_entry)
			return
	var packaged_json: PackedByteArray = reader.read_file("results.json")
	if not JSON.parse_string(packaged_json.get_string_from_utf8()) is Dictionary:
		reader.close()
		_fail("The benchmark ZIP contains invalid JSON.")
		return
	reader.close()

	_cleanup_test_files()
	runner.queue_free()
	print("Deepstar Foundry automatic benchmark tests passed: 15 combinations, statistics, CSV and ZIP.")
	quit(0)


func _cleanup_test_files() -> void:
	for path in [
		TEST_DIRECTORY.path_join("results.json"),
		TEST_DIRECTORY.path_join("results.csv"),
		TEST_DIRECTORY.path_join("captures/sample.png"),
		ZIP_PATH
	]:
		var absolute_path: String = ProjectSettings.globalize_path(path)
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(absolute_path)
	DirAccess.remove_absolute(ProjectSettings.globalize_path(TEST_DIRECTORY.path_join("captures")))
	DirAccess.remove_absolute(ProjectSettings.globalize_path(TEST_DIRECTORY))


func _fail(message: String) -> void:
	push_error(message)
	_cleanup_test_files()
	quit(1)
