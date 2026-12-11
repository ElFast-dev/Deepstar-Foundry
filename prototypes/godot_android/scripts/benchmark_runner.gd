extends Node
## Repeatable in-game graphics benchmark for the Android voxel prototype.

const SCALE_OPTIONS: Array[float] = [1.0, 0.85, 0.70]
const AA_LABELS: Array[String] = [
	"MSAA 2x",
	"MSAA 4x",
	"SMAA 1x",
	"FXAA",
	"Desactivado"
]
const WARMUP_SECONDS: float = 2.0
const SAMPLE_SECONDS: float = 5.0
const CONTROL_SCALE: float = 0.85
const CONTROL_AA_INDEX: int = 0

var _cancel_requested: bool = false
var _render_time_measurement_enabled: bool = false
var _overlay_layer: CanvasLayer
var _progress_label: Label
var _progress_bar: ProgressBar
var _cancel_button: Button
var _current_stage_text: String = ""
var _progress_value: float = 0.0


func cancel() -> void:
	_cancel_requested = true
	_update_overlay("Cancelando la prueba de forma segura...")


func build_test_matrix(seed_value: int) -> Array[Dictionary]:
	var configurations: Array[Dictionary] = []
	for scale_value in SCALE_OPTIONS:
		for aa_index in range(AA_LABELS.size()):
			configurations.append({
				"scale": scale_value,
				"aa_index": aa_index,
				"phase": "matrix"
			})

	var rng := RandomNumberGenerator.new()
	rng.seed = maxi(1, seed_value)
	for index in range(configurations.size() - 1, 0, -1):
		var swap_index: int = rng.randi_range(0, index)
		var temporary: Dictionary = configurations[index]
		configurations[index] = configurations[swap_index]
		configurations[swap_index] = temporary
	return configurations


func calculate_distribution(values: Array[float]) -> Dictionary:
	if values.is_empty():
		return {
			"samples": 0,
			"average": 0.0,
			"median": 0.0,
			"p95": 0.0,
			"p99": 0.0,
			"minimum": 0.0,
			"maximum": 0.0
		}

	var sorted_values: Array[float] = values.duplicate()
	sorted_values.sort()
	var total: float = 0.0
	for value in sorted_values:
		total += value

	var count: int = sorted_values.size()
	var median: float
	if count % 2 == 0:
		median = (
			sorted_values[count / 2 - 1] + sorted_values[count / 2]
		) * 0.5
	else:
		median = sorted_values[count / 2]

	var p95_index: int = clampi(int(ceil(float(count) * 0.95)) - 1, 0, count - 1)
	var p99_index: int = clampi(int(ceil(float(count) * 0.99)) - 1, 0, count - 1)
	return {
		"samples": count,
		"average": total / float(count),
		"median": median,
		"p95": sorted_values[p95_index],
		"p99": sorted_values[p99_index],
		"minimum": sorted_values[0],
		"maximum": sorted_values[count - 1]
	}


func build_csv(records: Array[Dictionary]) -> String:
	var columns: PackedStringArray = [
		"sequence",
		"phase",
		"resolution_3d_scale",
		"antialiasing",
		"frames",
		"elapsed_seconds",
		"average_fps",
		"minimum_one_second_fps",
		"frame_time_average_ms",
		"frame_time_median_ms",
		"frame_time_p95_ms",
		"frame_time_p99_ms",
		"frame_time_maximum_ms",
		"physics_time_average_ms",
		"physics_time_p95_ms",
		"render_cpu_time_average_ms",
		"render_cpu_time_p95_ms",
		"render_gpu_time_average_ms",
		"render_gpu_time_p95_ms",
		"frame_setup_cpu_average_ms",
		"rendered_frames",
		"process_frame_callbacks",
		"process_loop_rate",
		"engine_reported_fps_at_end",
		"gpu_time_available",
		"draw_calls_average",
		"draw_calls_maximum",
		"rendered_objects_average",
		"video_memory_average_bytes",
		"video_memory_peak_bytes",
		"app_static_memory_peak_bytes"
	]
	var lines: PackedStringArray = [",".join(columns)]
	for record in records:
		var frame_stats: Dictionary = record.get("frame_time_ms", {})
		var physics_stats: Dictionary = record.get("physics_time_ms", {})
		var render_cpu_stats: Dictionary = record.get("render_cpu_time_ms", {})
		var render_gpu_stats: Dictionary = record.get("render_gpu_time_ms", {})
		var frame_setup_stats: Dictionary = record.get("frame_setup_cpu_time_ms", {})
		var values: Array[String] = [
			str(record.get("sequence", 0)),
			str(record.get("phase", "")),
			_format_number(float(record.get("resolution_3d_scale", 1.0))),
			str(record.get("antialiasing", "")),
			str(record.get("frames", 0)),
			_format_number(float(record.get("elapsed_seconds", 0.0))),
			_format_number(float(record.get("average_fps", 0.0))),
			_format_number(float(record.get("minimum_one_second_fps", 0.0))),
			_format_number(float(frame_stats.get("average", 0.0))),
			_format_number(float(frame_stats.get("median", 0.0))),
			_format_number(float(frame_stats.get("p95", 0.0))),
			_format_number(float(frame_stats.get("p99", 0.0))),
			_format_number(float(frame_stats.get("maximum", 0.0))),
			_format_number(float(physics_stats.get("average", 0.0))),
			_format_number(float(physics_stats.get("p95", 0.0))),
			_format_number(float(render_cpu_stats.get("average", 0.0))),
			_format_number(float(render_cpu_stats.get("p95", 0.0))),
			_format_number(float(render_gpu_stats.get("average", 0.0))),
			_format_number(float(render_gpu_stats.get("p95", 0.0))),
			_format_number(float(frame_setup_stats.get("average", 0.0))),
			str(record.get("rendered_frames", record.get("frames", 0))),
			str(record.get("process_frame_callbacks", 0)),
			_format_number(float(record.get("process_loop_rate", 0.0))),
			_format_number(float(record.get("engine_reported_fps_at_end", 0.0))),
			str(record.get("gpu_time_available", false)),
			_format_number(float(record.get("draw_calls_average", 0.0))),
			_format_number(float(record.get("draw_calls_maximum", 0.0))),
			_format_number(float(record.get("rendered_objects_average", 0.0))),
			_format_number(float(record.get("video_memory_average_bytes", 0.0))),
			_format_number(float(record.get("video_memory_peak_bytes", 0.0))),
			_format_number(float(record.get("app_static_memory_peak_bytes", 0.0)))
		]
		lines.append(",".join(PackedStringArray(values)))
	return "\n".join(lines) + "\n"


func create_package(
	run_directory: String,
	zip_path: String,
	capture_entries: Array[String]
) -> int:
	var packer := ZIPPacker.new()
	packer.compression_level = ZIPPacker.COMPRESSION_FAST
	var open_error: Error = packer.open(zip_path)
	if open_error != OK:
		return open_error

	var readme := PackedStringArray([
		"Deepstar Foundry - Informe de benchmark",
		"",
		"results.json contiene el informe completo y los datos del dispositivo.",
		"results.csv contiene una tabla plana con una fila por configuracion.",
		"captures/ contiene cinco capturas PNG sin perdida a escala 3D 85%.",
		"",
		"El benchmark congela temporalmente al personaje y la camara.",
		"No modifica los bloques ni la base SQLite del mundo.",
		"FPS se calcula con el contador de fotogramas realmente dibujados.",
		"El tiempo CPU/GPU de renderizado se incluye cuando el dispositivo lo proporciona.",
		"Un tiempo GPU igual a cero significa que el dispositivo/controlador no lo expuso.",
	])
	var readme_error: Error = _write_zip_bytes(
		packer,
		"README.txt",
		"\n".join(readme).to_utf8_buffer()
	)
	if readme_error != OK:
		packer.close()
		return readme_error

	for filename in ["results.json", "results.csv"]:
		var file_error: Error = _write_zip_file(
			packer,
			run_directory.path_join(filename),
			filename
		)
		if file_error != OK:
			packer.close()
			return file_error

	for capture_entry in capture_entries:
		var source_path: String = run_directory.path_join(capture_entry)
		var zip_entry: String = capture_entry.replace("\\", "/")
		var capture_error: Error = _write_zip_file(packer, source_path, zip_entry)
		if capture_error != OK:
			packer.close()
			return capture_error

	return packer.close()


func run_suite(host: Node) -> Dictionary:
	_cancel_requested = false
	var hud_root: Control = host.get("_hud_root") as Control
	var hud_was_visible: bool = hud_root.visible if hud_root != null else true
	var original_scale: float = float(host.get("_resolution_3d_scale"))
	var original_aa_index: int = int(host.get("_antialiasing_mode_index"))
	var player: Node = host.get("_player") as Node
	var start_player_position: String = ""
	var start_camera_rotation: String = ""
	if player != null:
		start_player_position = str(player.get("global_position"))
		var camera: Node = host.get("_camera") as Node
		if camera != null:
			start_camera_rotation = str(camera.get("global_rotation_degrees"))

	var timestamp: String = Time.get_datetime_string_from_system(true)
	var run_id: String = timestamp.replace("-", "").replace(":", "").replace("T", "_").replace("Z", "")
	var run_directory: String = "user://benchmarks/deepstar_" + run_id
	var captures_directory: String = run_directory.path_join("captures")
	var directory_error: Error = DirAccess.make_dir_recursive_absolute(
		ProjectSettings.globalize_path(captures_directory)
	)
	if directory_error != OK:
		return {
			"success": false,
			"error": "No se pudo preparar la carpeta de resultados: %d" % directory_error
		}

	_create_overlay(host)
	var benchmark_viewport_rid: RID = host.get_viewport().get_viewport_rid()
	RenderingServer.viewport_set_measure_render_time(benchmark_viewport_rid, true)
	_render_time_measurement_enabled = true
	if player != null and player.has_method("set_benchmark_locked"):
		player.call("set_benchmark_locked", true)
	host.call("_set_mining_active", false)
	if hud_root != null:
		hud_root.visible = false

	var device_report: Dictionary = host.call("_build_debug_report")
	var seed_value: int = int(Time.get_ticks_usec() % 2147483647)
	var matrix: Array[Dictionary] = build_test_matrix(seed_value)
	var plan: Array[Dictionary] = []
	plan.append({
		"scale": CONTROL_SCALE,
		"aa_index": CONTROL_AA_INDEX,
		"phase": "control_before"
	})
	for configuration in matrix:
		plan.append(configuration)
	plan.append({
		"scale": CONTROL_SCALE,
		"aa_index": CONTROL_AA_INDEX,
		"phase": "control_after"
	})

	var records: Array[Dictionary] = []
	var capture_entries: Array[String] = []
	var completed_steps: int = 0
	var plan_total: int = plan.size()
	_update_overlay("Preparando la escena de prueba...", 0.0)
	await get_tree().process_frame
	await get_tree().process_frame
	var scene_ready: bool = await _wait_for_seconds(2.0, "Estabilizando el mundo")
	if not scene_ready:
		_cancel_requested = true

	for configuration in plan:
		if _cancel_requested:
			break
		var sequence: int = completed_steps + 1
		var record: Dictionary = await _run_configuration(
			host,
			configuration,
			sequence,
			plan_total,
			captures_directory,
			capture_entries
		)
		if not record.is_empty():
			records.append(record)
		completed_steps += 1
		_update_overlay(
			"Completado: %d de %d pruebas" % [completed_steps, plan_total],
			float(completed_steps) / float(plan_total)
		)

	var cancelled: bool = _cancel_requested
	host.call("_apply_benchmark_settings", original_scale, original_aa_index)
	RenderingServer.viewport_set_measure_render_time(benchmark_viewport_rid, false)
	_render_time_measurement_enabled = false
	if player != null and player.has_method("set_benchmark_locked"):
		player.call("set_benchmark_locked", false)
	if hud_root != null:
		hud_root.visible = hud_was_visible

	var zip_path: String = run_directory.path_join("Deepstar_Benchmark_" + run_id + ".zip")
	var summary: Dictionary = _build_run_report(
		device_report,
		records,
		capture_entries,
		seed_value,
		run_id,
		start_player_position,
		start_camera_rotation,
		cancelled,
		completed_steps,
		plan_total
	)
	var json_text: String = JSON.stringify(summary, "\t")
	var json_error: Error = _write_text_file(run_directory.path_join("results.json"), json_text)
	var csv_error: Error = _write_text_file(
		run_directory.path_join("results.csv"),
		build_csv(records)
	)
	var package_error: Error = FAILED
	if json_error == OK and csv_error == OK:
		package_error = create_package(run_directory, zip_path, capture_entries)

	if _overlay_layer != null:
		_overlay_layer.queue_free()
		_overlay_layer = null

	var successful: bool = records.size() > 0 and json_error == OK and csv_error == OK and package_error == OK
	if not successful:
		return {
			"success": false,
			"cancelled": cancelled,
			"records": records,
			"error": "No se pudieron guardar todos los resultados. JSON=%d CSV=%d ZIP=%d" % [
				json_error, csv_error, package_error
			]
		}

	return {
		"success": true,
		"cancelled": cancelled,
		"completed_steps": completed_steps,
		"total_steps": plan_total,
		"run_directory": run_directory,
		"zip_path": zip_path,
		"zip_filename": zip_path.get_file(),
		"capture_count": capture_entries.size(),
		"report": summary,
		"summary_text": _build_copy_summary(summary, records)
	}


func _run_configuration(
	host: Node,
	configuration: Dictionary,
	sequence: int,
	plan_total: int,
	captures_directory: String,
	capture_entries: Array[String]
) -> Dictionary:
	var scale_value: float = float(configuration.get("scale", CONTROL_SCALE))
	var aa_index: int = int(configuration.get("aa_index", CONTROL_AA_INDEX))
	var phase: String = str(configuration.get("phase", "matrix"))
	var scale_label: String = "%d%%" % int(round(scale_value * 100.0))
	var aa_label: String = AA_LABELS[aa_index]
	var test_label: String = "%d/%d · %s · %s" % [
		sequence, plan_total, scale_label, aa_label
	]

	host.call("_apply_benchmark_settings", scale_value, aa_index)
	_update_overlay(test_label + "\nPreparando renderizado...", float(sequence - 1) / float(plan_total))
	var warmup_finished: bool = await _wait_for_seconds(
		WARMUP_SECONDS,
		"Estabilizando " + test_label
	)
	if not warmup_finished:
		return {}

	_update_overlay(test_label + "\nMidiendo 5 segundos...", float(sequence - 1) / float(plan_total))
	var record: Dictionary = await _measure_configuration(host, configuration)
	if record.is_empty():
		return {}
	record["sequence"] = sequence
	record["phase"] = phase
	record["resolution_3d_scale"] = scale_value
	record["antialiasing"] = aa_label
	record["msaa_3d"] = int(host.get_viewport().msaa_3d)
	record["screen_space_aa"] = int(host.get_viewport().screen_space_aa)
	record["complete"] = not _cancel_requested

	if (
		not _cancel_requested
		and phase == "matrix"
		and is_equal_approx(scale_value, CONTROL_SCALE)
	):
		var capture_filename: String = "captures/%02d_85pct_%s.png" % [
			aa_index + 1,
			_safe_filename(aa_label)
		]
		var capture_path: String = captures_directory.path_join(capture_filename.get_file())
		var capture_ok: bool = await _capture_viewport(host, capture_path)
		if capture_ok:
			record["capture"] = capture_filename
			capture_entries.append(capture_filename)
		else:
			record["capture_error"] = "No se pudo guardar la captura de esta configuración."

	return record


func _measure_configuration(host: Node, _configuration: Dictionary) -> Dictionary:
	var frame_times: Array[float] = []
	var physics_times: Array[float] = []
	var render_cpu_times: Array[float] = []
	var render_gpu_times: Array[float] = []
	var frame_setup_cpu_times: Array[float] = []
	var draw_calls: Array[float] = []
	var rendered_objects: Array[float] = []
	var video_memory: Array[float] = []
	var texture_memory: Array[float] = []
	var buffer_memory: Array[float] = []
	var app_memory: Array[float] = []
	var one_second_fps: Array[float] = []

	var viewport_rid: RID = host.get_viewport().get_viewport_rid()
	var start_usec: int = Time.get_ticks_usec()
	var end_usec: int = start_usec + int(SAMPLE_SECONDS * 1000000.0)
	var bucket_start_usec: int = start_usec
	var bucket_frames_drawn: int = 0
	var process_frame_callbacks: int = 0
	var rendered_frame_count: int = 0
	var start_drawn_frame_count: int = Engine.get_frames_drawn()
	var last_drawn_frame_count: int = start_drawn_frame_count

	while Time.get_ticks_usec() < end_usec and not _cancel_requested:
		await get_tree().process_frame
		var now_usec: int = Time.get_ticks_usec()
		if now_usec >= end_usec:
			break

		process_frame_callbacks += 1
		var current_drawn_frame_count: int = Engine.get_frames_drawn()
		var newly_drawn_frames: int = maxi(0, current_drawn_frame_count - last_drawn_frame_count)
		last_drawn_frame_count = current_drawn_frame_count
		rendered_frame_count += newly_drawn_frames
		bucket_frames_drawn += newly_drawn_frames

		var frame_ms: float = float(Performance.get_monitor(Performance.TIME_PROCESS)) * 1000.0
		var physics_ms: float = float(Performance.get_monitor(Performance.TIME_PHYSICS_PROCESS)) * 1000.0
		var render_cpu_ms: float = 0.0
		var render_gpu_ms: float = 0.0
		if _render_time_measurement_enabled:
			render_cpu_ms = RenderingServer.viewport_get_measured_render_time_cpu(viewport_rid)
			render_gpu_ms = RenderingServer.viewport_get_measured_render_time_gpu(viewport_rid)
		var frame_setup_cpu_ms: float = RenderingServer.get_frame_setup_time_cpu()

		if frame_ms > 0.0:
			frame_times.append(frame_ms)
		if physics_ms >= 0.0:
			physics_times.append(physics_ms)
		if render_cpu_ms > 0.0:
			render_cpu_times.append(render_cpu_ms)
		if render_gpu_ms > 0.0:
			render_gpu_times.append(render_gpu_ms)
		if frame_setup_cpu_ms >= 0.0:
			frame_setup_cpu_times.append(frame_setup_cpu_ms)
		draw_calls.append(float(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME)))
		rendered_objects.append(float(Performance.get_monitor(Performance.RENDER_TOTAL_OBJECTS_IN_FRAME)))
		video_memory.append(float(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED)))
		texture_memory.append(float(Performance.get_monitor(Performance.RENDER_TEXTURE_MEM_USED)))
		buffer_memory.append(float(Performance.get_monitor(Performance.RENDER_BUFFER_MEM_USED)))
		app_memory.append(float(OS.get_static_memory_usage()))

		if now_usec - bucket_start_usec >= 1000000:
			var bucket_seconds: float = float(now_usec - bucket_start_usec) / 1000000.0
			one_second_fps.append(float(bucket_frames_drawn) / bucket_seconds)
			bucket_start_usec = now_usec
			bucket_frames_drawn = 0

	var elapsed_usec: int = maxi(1, Time.get_ticks_usec() - start_usec)
	var elapsed_seconds: float = float(elapsed_usec) / 1000000.0
	var final_drawn_frame_count: int = Engine.get_frames_drawn()
	var actual_rendered_frames: int = maxi(
		rendered_frame_count,
		final_drawn_frame_count - start_drawn_frame_count
	)
	if bucket_frames_drawn > 0:
		var tail_seconds: float = float(Time.get_ticks_usec() - bucket_start_usec) / 1000000.0
		if tail_seconds > 0.0:
			one_second_fps.append(float(bucket_frames_drawn) / tail_seconds)

	var frame_stats: Dictionary = calculate_distribution(frame_times)
	var physics_stats: Dictionary = calculate_distribution(physics_times)
	var render_cpu_stats: Dictionary = calculate_distribution(render_cpu_times)
	var render_gpu_stats: Dictionary = calculate_distribution(render_gpu_times)
	var frame_setup_cpu_stats: Dictionary = calculate_distribution(frame_setup_cpu_times)
	return {
		"frames": actual_rendered_frames,
		"rendered_frames": actual_rendered_frames,
		"process_frame_callbacks": process_frame_callbacks,
		"process_loop_rate": float(process_frame_callbacks) / elapsed_seconds,
		"elapsed_seconds": elapsed_seconds,
		"average_fps": float(actual_rendered_frames) / elapsed_seconds,
		"engine_reported_fps_at_end": Engine.get_frames_per_second(),
		"minimum_one_second_fps": _minimum(one_second_fps),
		"maximum_one_second_fps": _maximum(one_second_fps),
		"one_second_fps_samples": one_second_fps,
		"frame_time_ms": frame_stats,
		"physics_time_ms": physics_stats,
		"render_cpu_time_ms": render_cpu_stats,
		"render_gpu_time_ms": render_gpu_stats,
		"frame_setup_cpu_time_ms": frame_setup_cpu_stats,
		"gpu_time_available": not render_gpu_stats.is_empty(),
		"render_cpu_time_available": not render_cpu_stats.is_empty(),
		"draw_calls_average": _average(draw_calls),
		"draw_calls_maximum": _maximum(draw_calls),
		"rendered_objects_average": _average(rendered_objects),
		"rendered_objects_maximum": _maximum(rendered_objects),
		"video_memory_average_bytes": _average(video_memory),
		"video_memory_peak_bytes": _maximum(video_memory),
		"texture_memory_peak_bytes": _maximum(texture_memory),
		"buffer_memory_peak_bytes": _maximum(buffer_memory),
		"app_static_memory_average_bytes": _average(app_memory),
		"app_static_memory_peak_bytes": _maximum(app_memory)
	}


func _build_run_report(
	device_report: Dictionary,
	records: Array[Dictionary],
	capture_entries: Array[String],
	seed_value: int,
	run_id: String,
	player_position: String,
	camera_rotation: String,
	cancelled: bool,
	completed_steps: int,
	total_steps: int
) -> Dictionary:
	var baseline_before: Dictionary = {}
	var baseline_after: Dictionary = {}
	for record in records:
		if str(record.get("phase", "")) == "control_before":
			baseline_before = record
		elif str(record.get("phase", "")) == "control_after":
			baseline_after = record

	var drift: float = 0.0
	if not baseline_before.is_empty() and not baseline_after.is_empty():
		var before_fps: float = float(baseline_before.get("average_fps", 0.0))
		var after_fps: float = float(baseline_after.get("average_fps", 0.0))
		if before_fps > 0.0:
			drift = ((after_fps - before_fps) / before_fps) * 100.0

	var gpu_time_available: bool = false
	var render_cpu_time_available: bool = false
	for record in records:
		gpu_time_available = gpu_time_available or bool(record.get("gpu_time_available", false))
		render_cpu_time_available = render_cpu_time_available or bool(record.get("render_cpu_time_available", false))

	var completed_matrix_count: int = 0
	for record in records:
		if str(record.get("phase", "")) == "matrix" and bool(record.get("complete", false)):
			completed_matrix_count += 1

	var device: Dictionary = device_report.get("device", {})
	var engine: Dictionary = device_report.get("engine", {})
	var graphics: Dictionary = device_report.get("graphics", {})
	return {
		"benchmark_report_version": 1,
		"benchmark_name": "Deepstar Foundry automatic graphics benchmark",
		"run_id": run_id,
		"generated_at_utc": Time.get_datetime_string_from_system(true),
		"status": "cancelled" if cancelled else "completed",
		"completed_steps": completed_steps,
		"total_steps": total_steps,
		"completed_matrix_configurations": completed_matrix_count,
		"device": device,
		"engine": engine,
		"graphics_adapter": graphics,
		"methodology": {
			"matrix": "3 resolution scales x 5 antialiasing modes",
			"matrix_configurations": 15,
			"control_runs": 2,
			"control_configuration": "85% + MSAA 2x before and after the matrix",
			"configuration_order_seed": seed_value,
			"warmup_seconds_per_configuration": WARMUP_SECONDS,
			"measurement_seconds_per_configuration": SAMPLE_SECONDS,
			"player_and_camera_locked": true,
			"world_and_voxel_database_modified": false,
			"screenshots": "One lossless PNG capture per AA mode at 85% resolution, same frozen camera",
			"frame_time_source": "Godot Performance.TIME_PROCESS, milliseconds per rendered frame as reported by the engine",
			"average_fps_source": "Engine.get_frames_drawn delta / monotonic elapsed seconds",
			"process_loop_rate_source": "SceneTree.process_frame callbacks / monotonic elapsed seconds; recorded separately from rendered FPS",
			"render_cpu_time_source": "RenderingServer.viewport_get_measured_render_time_cpu when available",
			"render_gpu_time_source": "RenderingServer.viewport_get_measured_render_time_gpu when available",
			"render_time_measurement_enabled": true,
			"gpu_time_available": gpu_time_available,
			"render_cpu_time_available": render_cpu_time_available,
			"baseline_drift_warning_threshold_percent": 10.0,
			"near_baseline_drift_threshold_percent": 8.0,
			"known_measurement_limits": [
				"RenderingServer GPU timing can return zero on devices or drivers that do not expose supported measurements.",
				"Static app memory is unavailable or zero in some release builds.",
				"The phone's physical RAM total and SoC temperature are not exposed by this portable report.",
				"A change greater than 10% between the before/after control runs suggests drift or thermal/load effects; it is not a direct temperature measurement."
			]
		},
		"scene": {
			"player_position": player_position,
			"camera_rotation_degrees": camera_rotation
		},
		"baseline_drift": {
			"average_fps_change_percent": drift,
			"possible_drift_warning": absf(drift) >= 10.0,
			"near_threshold_warning": absf(drift) >= 8.0 and absf(drift) < 10.0,
			"warning_threshold_percent": 10.0,
			"before_average_fps": float(baseline_before.get("average_fps", 0.0)),
			"after_average_fps": float(baseline_after.get("average_fps", 0.0))
		},
		"captures": capture_entries,
		"results": records
	}


func _build_copy_summary(report: Dictionary, records: Array[Dictionary]) -> String:
	var gpu_available: bool = bool(report.get("methodology", {}).get("gpu_time_available", false))
	var lines: PackedStringArray = [
		"DEEPSTAR FOUNDRY - BENCHMARK",
		"Run: " + str(report.get("run_id", "")),
		"Dispositivo: " + str(report.get("device", {}).get("model", "no disponible")),
		"GPU: " + str(report.get("graphics_adapter", {}).get("adapter_name", "no disponible")),
		"Resultados: " + str(records.size()),
		"Escala / AA / FPS dibujados / GPU p95 (ms)"
	]
	for record in records:
		var gpu_stats: Dictionary = record.get("render_gpu_time_ms", {})
		lines.append("%s | %s | %.1f | %s" % [
			str(record.get("resolution_3d_scale", 1.0)),
			str(record.get("antialiasing", "")),
			float(record.get("average_fps", 0.0)),
			("%.2f" % float(gpu_stats.get("p95", 0.0))) if gpu_available else "no disponible"
		])
	var drift: Dictionary = report.get("baseline_drift", {})
	lines.append("Deriva baseline: %.2f%%" % float(drift.get("average_fps_change_percent", 0.0)))
	if bool(drift.get("near_threshold_warning", false)):
		lines.append("AVISO: la deriva se acerca al umbral del 10%.")
	elif bool(drift.get("possible_drift_warning", false)):
		lines.append("AVISO: deriva superior o igual al 10%; repetir en condiciones estables.")
	lines.append("El ZIP incluye JSON, CSV y capturas PNG sin perdida.")
	return "\n".join(lines)


func _capture_viewport(host: Node, output_path: String) -> bool:
	if _overlay_layer != null:
		_overlay_layer.visible = false
	await RenderingServer.frame_post_draw
	var image: Image = host.get_viewport().get_texture().get_image()
	if image == null or image.is_empty():
		if _overlay_layer != null:
			_overlay_layer.visible = true
		return false
	var save_error: Error = image.save_png(output_path)
	image = null
	if _overlay_layer != null:
		_overlay_layer.visible = true
	await get_tree().process_frame
	return save_error == OK


func _create_overlay(host: Node) -> void:
	_overlay_layer = CanvasLayer.new()
	_overlay_layer.name = "BenchmarkProgressLayer"
	_overlay_layer.layer = 50
	host.add_child(_overlay_layer)

	var blocker := Control.new()
	blocker.name = "BenchmarkInputBlocker"
	blocker.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	blocker.mouse_filter = Control.MOUSE_FILTER_STOP
	_overlay_layer.add_child(blocker)

	var background := ColorRect.new()
	background.color = Color(0.015, 0.025, 0.04, 0.84)
	background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	background.mouse_filter = Control.MOUSE_FILTER_STOP
	blocker.add_child(background)

	var panel := PanelContainer.new()
	panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
	panel.offset_left = -245.0
	panel.offset_top = -118.0
	panel.offset_right = 245.0
	panel.offset_bottom = 118.0
	var panel_style := StyleBoxFlat.new()
	panel_style.bg_color = Color(0.035, 0.065, 0.10, 0.98)
	panel_style.border_color = Color(0.48, 0.68, 0.84, 0.96)
	panel_style.set_border_width_all(2)
	panel_style.set_corner_radius_all(16)
	panel_style.content_margin_left = 18.0
	panel_style.content_margin_right = 18.0
	panel_style.content_margin_top = 16.0
	panel_style.content_margin_bottom = 16.0
	panel.add_theme_stylebox_override("panel", panel_style)
	blocker.add_child(panel)

	var column := VBoxContainer.new()
	column.add_theme_constant_override("separation", 12)
	panel.add_child(column)

	var title := Label.new()
	title.text = "PRUEBA AUTOMÁTICA DE RENDIMIENTO"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.add_theme_font_size_override("font_size", 18)
	title.add_theme_color_override("font_color", Color(0.90, 0.95, 1.0))
	column.add_child(title)

	_progress_label = Label.new()
	_progress_label.text = "Preparando..."
	_progress_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	_progress_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_progress_label.add_theme_font_size_override("font_size", 14)
	_progress_label.add_theme_color_override("font_color", Color(0.86, 0.91, 0.96))
	column.add_child(_progress_label)

	var note := Label.new()
	note.text = "No muevas el teléfono. El personaje y la cámara están pausados; tu mundo no se modifica."
	note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	note.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	note.add_theme_font_size_override("font_size", 12)
	note.add_theme_color_override("font_color", Color(0.70, 0.80, 0.88))
	column.add_child(note)

	_progress_bar = ProgressBar.new()
	_progress_bar.min_value = 0.0
	_progress_bar.max_value = 100.0
	_progress_bar.value = 0.0
	_progress_bar.show_percentage = true
	column.add_child(_progress_bar)

	_cancel_button = Button.new()
	_cancel_button.text = "CANCELAR PRUEBA"
	_cancel_button.custom_minimum_size = Vector2(0.0, 42.0)
	_cancel_button.focus_mode = Control.FOCUS_NONE
	_cancel_button.pressed.connect(cancel)
	column.add_child(_cancel_button)


func _update_overlay(message: String, progress: float = -1.0) -> void:
	_current_stage_text = message
	if _progress_label != null:
		_progress_label.text = message
	if progress >= 0.0 and _progress_bar != null:
		_progress_bar.value = clampf(progress * 100.0, 0.0, 100.0)


func _wait_for_seconds(seconds: float, phase_label: String) -> bool:
	var start_usec: int = Time.get_ticks_usec()
	var duration_usec: int = int(seconds * 1000000.0)
	var next_update_usec: int = start_usec
	while Time.get_ticks_usec() - start_usec < duration_usec:
		if _cancel_requested:
			return false
		await get_tree().process_frame
		var now_usec: int = Time.get_ticks_usec()
		if now_usec - next_update_usec >= 250000:
			next_update_usec = now_usec
			var elapsed: float = float(now_usec - start_usec) / 1000000.0
			var remaining: float = maxf(0.0, seconds - elapsed)
			_update_overlay("%s · %.1f s" % [phase_label, remaining])
	return not _cancel_requested


func _write_text_file(path: String, content: String) -> Error:
	var file: FileAccess = FileAccess.open(path, FileAccess.WRITE)
	if file == null:
		return FileAccess.get_open_error()
	file.store_string(content)
	file.close()
	return OK


func _write_zip_file(packer: ZIPPacker, source_path: String, entry_path: String) -> Error:
	var file: FileAccess = FileAccess.open(source_path, FileAccess.READ)
	if file == null:
		return FileAccess.get_open_error()
	var bytes: PackedByteArray = file.get_buffer(file.get_length())
	file.close()
	return _write_zip_bytes(packer, entry_path, bytes)


func _write_zip_bytes(packer: ZIPPacker, entry_path: String, bytes: PackedByteArray) -> Error:
	var start_error: Error = packer.start_file(entry_path)
	if start_error != OK:
		return start_error
	var write_error: Error = packer.write_file(bytes)
	var close_error: Error = packer.close_file()
	if write_error != OK:
		return write_error
	return close_error


func _format_number(value: float) -> String:
	return "%.5f" % value


func _average(values: Array[float]) -> float:
	if values.is_empty():
		return 0.0
	var total: float = 0.0
	for value in values:
		total += value
	return total / float(values.size())


func _minimum(values: Array[float]) -> float:
	if values.is_empty():
		return 0.0
	var result: float = values[0]
	for value in values:
		result = minf(result, value)
	return result


func _maximum(values: Array[float]) -> float:
	if values.is_empty():
		return 0.0
	var result: float = values[0]
	for value in values:
		result = maxf(result, value)
	return result


func _safe_filename(value: String) -> String:
	var result: String = value.to_lower().replace(" ", "_")
	result = result.replace("×", "x").replace("—", "-")
	result = result.replace("/", "_").replace("\\", "_")
	return result
