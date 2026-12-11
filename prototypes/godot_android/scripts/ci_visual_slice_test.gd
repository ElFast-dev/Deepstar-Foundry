extends SceneTree
## CI test for the visual slice and the approved 1.85 m player scale.

const VISUAL_SLICE_SCRIPT: Script = preload("res://scripts/visual_slice.gd")
const PLAYER_SCENE: PackedScene = preload("res://scenes/player.tscn")
const EXPECTED_ROBOT_HEIGHT: float = 1.85


func _initialize() -> void:
	call_deferred("_run_test")


func _run_test() -> void:
	var visual_slice := VISUAL_SLICE_SCRIPT.new() as Node3D
	if visual_slice == null:
		_fail("Could not instantiate the visual slice.")
		return
	root.add_child(visual_slice)
	await process_frame

	var required_nodes: Array[String] = [
		"RockFormation",
		"CopperOreSample",
		"StylizedTree",
		"RobotReference",
		"IndustrialSilhouette"
	]
	for required_name in required_nodes:
		if visual_slice.find_child(required_name, true, false) == null:
			_fail("Visual slice is missing required node: " + required_name)
			return

	var robot := visual_slice.get_node("RobotReference") as Node3D
	var robot_meshes := robot.find_children("*", "MeshInstance3D", true, false)
	if robot_meshes.size() < 35:
		_fail("Robot reference is missing its primary/secondary forms. Mesh count=" + str(robot_meshes.size()))
		return

	var measured_height := _measure_robot_height(robot, robot_meshes)
	if not is_equal_approx(measured_height, EXPECTED_ROBOT_HEIGHT):
		_fail(
			"Robot reference height mismatch. Expected %.2f m, measured %.4f m."
			% [EXPECTED_ROBOT_HEIGHT, measured_height]
		)
		return

	var player := PLAYER_SCENE.instantiate() as CharacterBody3D
	if player == null:
		_fail("Could not instantiate the first-person player scene.")
		return
	var collision := player.get_node("CollisionShape3D") as CollisionShape3D
	var capsule := collision.shape as CapsuleShape3D
	var camera := player.get_node("Camera3D") as Camera3D
	if capsule == null or not is_equal_approx(capsule.height, EXPECTED_ROBOT_HEIGHT):
		_fail("Player collision capsule does not match the approved 1.85 m height.")
		return
	if not is_equal_approx(collision.position.y, EXPECTED_ROBOT_HEIGHT * 0.5):
		_fail("Player capsule centre is not aligned to the 1.85 m body height.")
		return
	if camera.position.y <= 1.5 or camera.position.y >= EXPECTED_ROBOT_HEIGHT:
		_fail("First-person camera height is outside the expected body range.")
		return

	var robot_mesh_count: int = robot_meshes.size()
	player.free()
	visual_slice.free()
	print(
		"Deepstar Foundry visual slice tests passed: scene composition, "
		+ "%.2f m robot reference, %d robot meshes and player collision/camera scale."
		% [measured_height, robot_mesh_count]
	)
	quit(0)


func _measure_robot_height(robot: Node3D, mesh_nodes: Array[Node]) -> float:
	var min_y: float = INF
	var max_y: float = -INF
	var inverse_robot_transform: Transform3D = robot.global_transform.affine_inverse()
	for item in mesh_nodes:
		var mesh_instance := item as MeshInstance3D
		if mesh_instance == null or mesh_instance.mesh == null:
			continue
		var mesh_aabb: AABB = mesh_instance.mesh.get_aabb()
		var minimum: Vector3 = mesh_aabb.position
		var maximum: Vector3 = mesh_aabb.position + mesh_aabb.size
		var relative_transform: Transform3D = inverse_robot_transform * mesh_instance.global_transform
		for x_value in [minimum.x, maximum.x]:
			for y_value in [minimum.y, maximum.y]:
				for z_value in [minimum.z, maximum.z]:
					var point: Vector3 = relative_transform * Vector3(x_value, y_value, z_value)
					min_y = minf(min_y, point.y)
					max_y = maxf(max_y, point.y)
	return max_y - min_y


func _fail(message: String) -> void:
	push_error("Deepstar Foundry visual slice test failed: " + message)
	quit(1)
