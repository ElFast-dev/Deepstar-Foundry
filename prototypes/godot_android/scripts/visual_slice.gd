extends Node3D
## Lightweight procedural preview of the approved voxel-industrial-stylized art direction.
## Preview meshes are display-only placeholders, not final gameplay assets.

const ROBOT_HEIGHT_METERS: float = 1.85
var _materials: Dictionary = {}


func _ready() -> void:
	name = "FirstVisualSlice"
	_create_material_palette()
	_create_rock_formation(Vector3(-4.2, 0.0, -9.0))
	_create_stylized_tree(Vector3(6.0, 0.0, -12.0))
	_create_robot_reference(Vector3(3.2, 0.0, -8.8))
	_create_industrial_silhouette(Vector3(0.0, 0.0, -15.0))


func _create_material_palette() -> void:
	_materials = {
		"stone": _make_material(Color(0.36, 0.40, 0.39), 0.04, 0.92),
		"stone_light": _make_material(Color(0.49, 0.52, 0.49), 0.02, 0.90),
		"stone_dark": _make_material(Color(0.22, 0.27, 0.28), 0.05, 0.88),
		"copper": _make_material(Color(0.77, 0.34, 0.14), 0.18, 0.56),
		"copper_light": _make_material(Color(0.94, 0.56, 0.23), 0.12, 0.52),
		"bark": _make_material(Color(0.31, 0.23, 0.16), 0.0, 0.98),
		"foliage": _make_material(Color(0.24, 0.43, 0.29), 0.0, 0.96),
		"foliage_light": _make_material(Color(0.40, 0.57, 0.33), 0.0, 0.94),
		"armor": _make_material(Color(0.91, 0.48, 0.035), 0.12, 0.63),
		"armor_light": _make_material(Color(1.0, 0.67, 0.08), 0.08, 0.58),
		"graphite": _make_material(Color(0.075, 0.09, 0.105), 0.24, 0.70),
		"metal": _make_material(Color(0.39, 0.45, 0.48), 0.42, 0.48),
		"metal_light": _make_material(Color(0.66, 0.70, 0.69), 0.36, 0.42),
		"blue": _make_material(Color(0.035, 0.20, 0.62), 0.18, 0.48),
		"cyan": _make_material(Color(0.025, 0.69, 0.86), 0.06, 0.38),
		"visor": _make_material(Color(0.025, 0.045, 0.06), 0.32, 0.28)
	}


func _make_material(color: Color, metallic: float, roughness: float) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = color
	material.metallic = metallic
	material.roughness = roughness
	return material


func _add_box(
	parent: Node3D,
	node_name: String,
	size: Vector3,
	position: Vector3,
	material: Material,
	rotation_degrees: Vector3 = Vector3.ZERO
) -> MeshInstance3D:
	var box := BoxMesh.new()
	box.size = size
	var instance := MeshInstance3D.new()
	instance.name = node_name
	instance.mesh = box
	instance.material_override = material
	instance.position = position
	instance.rotation_degrees = rotation_degrees
	instance.cast_shadow = GeometryInstance3D.SHADOW_CASTING_SETTING_OFF
	parent.add_child(instance)
	return instance


func _create_rock_formation(origin: Vector3) -> void:
	var rock := Node3D.new()
	rock.name = "RockFormation"
	rock.position = origin
	add_child(rock)
	_add_box(rock, "RockBaseLeft", Vector3(1.25, 0.78, 1.00), Vector3(-0.46, 0.39, 0.0), _materials["stone"], Vector3(0.0, 8.0, 3.0))
	_add_box(rock, "RockBaseRight", Vector3(0.95, 0.62, 0.88), Vector3(0.48, 0.31, -0.05), _materials["stone_dark"], Vector3(0.0, -11.0, -4.0))
	_add_box(rock, "RockUpper", Vector3(0.84, 0.76, 0.76), Vector3(-0.28, 1.08, -0.05), _materials["stone_light"], Vector3(0.0, 17.0, 0.0))
	_add_box(rock, "RockFrontLedge", Vector3(0.68, 0.36, 0.48), Vector3(0.40, 0.73, 0.48), _materials["stone"], Vector3(0.0, -8.0, 6.0))
	_add_box(rock, "RockSmallFragment", Vector3(0.36, 0.30, 0.34), Vector3(-1.0, 0.15, 0.72), _materials["stone_light"], Vector3(0.0, 12.0, 0.0))

	var copper_sample := Node3D.new()
	copper_sample.name = "CopperOreSample"
	rock.add_child(copper_sample)
	_add_box(copper_sample, "CopperVeinLower", Vector3(0.28, 0.34, 0.18), Vector3(-0.43, 0.76, 0.55), _materials["copper"])
	_add_box(copper_sample, "CopperVeinUpper", Vector3(0.22, 0.25, 0.18), Vector3(-0.26, 1.03, 0.48), _materials["copper_light"])
	_add_box(copper_sample, "CopperVeinRight", Vector3(0.19, 0.28, 0.16), Vector3(-0.04, 0.89, 0.52), _materials["copper"])
	_add_box(copper_sample, "CopperVeinSmall", Vector3(0.13, 0.17, 0.13), Vector3(-0.58, 0.98, 0.42), _materials["copper_light"])


func _create_stylized_tree(origin: Vector3) -> void:
	var tree := Node3D.new()
	tree.name = "StylizedTree"
	tree.position = origin
	add_child(tree)
	_add_box(tree, "TreeTrunk", Vector3(0.34, 1.55, 0.34), Vector3(0.0, 0.775, 0.0), _materials["bark"])
	_add_box(tree, "TreeBranchLeft", Vector3(0.85, 0.20, 0.22), Vector3(-0.28, 1.35, 0.0), _materials["bark"], Vector3(0.0, 0.0, -24.0))
	_add_box(tree, "TreeBranchRight", Vector3(0.76, 0.18, 0.22), Vector3(0.29, 1.55, 0.0), _materials["bark"], Vector3(0.0, 0.0, 22.0))
	_add_box(tree, "FoliageLower", Vector3(1.55, 0.86, 1.18), Vector3(0.0, 1.95, 0.0), _materials["foliage"], Vector3(0.0, 8.0, 0.0))
	_add_box(tree, "FoliageUpper", Vector3(1.12, 0.82, 0.96), Vector3(0.02, 2.55, -0.02), _materials["foliage_light"], Vector3(0.0, -7.0, 0.0))
	_add_box(tree, "FoliageSideLeft", Vector3(0.72, 0.62, 0.74), Vector3(-0.65, 2.05, 0.05), _materials["foliage_light"], Vector3(0.0, 12.0, 0.0))
	_add_box(tree, "FoliageSideRight", Vector3(0.70, 0.58, 0.70), Vector3(0.66, 2.03, 0.03), _materials["foliage"], Vector3(0.0, -12.0, 0.0))


func _create_robot_reference(origin: Vector3) -> void:
	var robot := Node3D.new()
	robot.name = "RobotReference"
	robot.position = origin
	robot.set_meta("design_height_m", ROBOT_HEIGHT_METERS)
	add_child(robot)

	var armor: Material = _materials["armor"]
	var armor_light: Material = _materials["armor_light"]
	var graphite: Material = _materials["graphite"]
	var metal: Material = _materials["metal"]
	var metal_light: Material = _materials["metal_light"]
	var blue: Material = _materials["blue"]
	var cyan: Material = _materials["cyan"]
	var visor: Material = _materials["visor"]

	# Feet and legs.
	_add_box(robot, "FootLeft", Vector3(0.29, 0.12, 0.43), Vector3(-0.18, 0.06, 0.08), graphite)
	_add_box(robot, "FootRight", Vector3(0.29, 0.12, 0.43), Vector3(0.18, 0.06, 0.08), graphite)
	_add_box(robot, "ToeArmorLeft", Vector3(0.22, 0.07, 0.18), Vector3(-0.18, 0.075, 0.27), metal_light)
	_add_box(robot, "ToeArmorRight", Vector3(0.22, 0.07, 0.18), Vector3(0.18, 0.075, 0.27), metal_light)
	_add_box(robot, "LowerLegLeft", Vector3(0.22, 0.40, 0.25), Vector3(-0.18, 0.34, 0.0), metal)
	_add_box(robot, "LowerLegRight", Vector3(0.22, 0.40, 0.25), Vector3(0.18, 0.34, 0.0), metal)
	_add_box(robot, "ShinArmorLeft", Vector3(0.23, 0.29, 0.07), Vector3(-0.18, 0.35, 0.15), armor)
	_add_box(robot, "ShinArmorRight", Vector3(0.23, 0.29, 0.07), Vector3(0.18, 0.35, 0.15), armor)
	_add_box(robot, "KneeJointLeft", Vector3(0.23, 0.15, 0.27), Vector3(-0.18, 0.59, 0.0), graphite)
	_add_box(robot, "KneeJointRight", Vector3(0.23, 0.15, 0.27), Vector3(0.18, 0.59, 0.0), graphite)
	_add_box(robot, "UpperLegLeft", Vector3(0.25, 0.35, 0.27), Vector3(-0.18, 0.80, 0.0), metal)
	_add_box(robot, "UpperLegRight", Vector3(0.25, 0.35, 0.27), Vector3(0.18, 0.80, 0.0), metal)
	_add_box(robot, "ThighArmorLeft", Vector3(0.26, 0.27, 0.08), Vector3(-0.18, 0.80, 0.17), armor_light)
	_add_box(robot, "ThighArmorRight", Vector3(0.26, 0.27, 0.08), Vector3(0.18, 0.80, 0.17), armor_light)

	# Pelvis and chest.
	_add_box(robot, "PelvisCore", Vector3(0.48, 0.25, 0.31), Vector3(0.0, 1.00, 0.0), graphite)
	_add_box(robot, "PelvisFrontPlate", Vector3(0.43, 0.16, 0.08), Vector3(0.0, 1.03, 0.18), metal)
	_add_box(robot, "TorsoCore", Vector3(0.56, 0.51, 0.34), Vector3(0.0, 1.34, 0.0), graphite)
	_add_box(robot, "ChestArmor", Vector3(0.47, 0.45, 0.10), Vector3(0.0, 1.36, 0.21), armor)
	_add_box(robot, "ChestCenterPanel", Vector3(0.26, 0.38, 0.055), Vector3(0.0, 1.36, 0.285), armor_light)
	for index in range(4):
		var grille_y: float = 1.22 + float(index) * 0.09
		_add_box(robot, "ChestGrille_%d" % index, Vector3(0.19, 0.025, 0.018), Vector3(0.0, grille_y, 0.317), graphite)

	# Arms; these small housings only suggest stowed modules without deciding left/right assignment.
	_add_box(robot, "ShoulderLeft", Vector3(0.31, 0.24, 0.34), Vector3(-0.43, 1.48, 0.0), armor)
	_add_box(robot, "ShoulderRight", Vector3(0.31, 0.24, 0.34), Vector3(0.43, 1.48, 0.0), armor)
	_add_box(robot, "UpperArmLeft", Vector3(0.20, 0.30, 0.23), Vector3(-0.47, 1.25, 0.0), graphite)
	_add_box(robot, "UpperArmRight", Vector3(0.20, 0.30, 0.23), Vector3(0.47, 1.25, 0.0), graphite)
	_add_box(robot, "ElbowLeft", Vector3(0.22, 0.14, 0.24), Vector3(-0.47, 1.07, 0.0), metal)
	_add_box(robot, "ElbowRight", Vector3(0.22, 0.14, 0.24), Vector3(0.47, 1.07, 0.0), metal)
	_add_box(robot, "ForearmLeft", Vector3(0.22, 0.25, 0.26), Vector3(-0.47, 0.88, 0.0), metal)
	_add_box(robot, "ForearmRight", Vector3(0.22, 0.25, 0.26), Vector3(0.47, 0.88, 0.0), metal)
	_add_box(robot, "ForearmBlueBandLeft", Vector3(0.235, 0.12, 0.275), Vector3(-0.47, 0.93, 0.0), blue)
	_add_box(robot, "ForearmBlueBandRight", Vector3(0.235, 0.12, 0.275), Vector3(0.47, 0.93, 0.0), blue)
	_add_box(robot, "ToolCartridgeLeft", Vector3(0.12, 0.20, 0.20), Vector3(-0.59, 0.89, 0.02), armor)
	_add_box(robot, "ToolCartridgeRight", Vector3(0.12, 0.20, 0.20), Vector3(0.59, 0.89, 0.02), armor_light)
	_add_box(robot, "WristLeft", Vector3(0.16, 0.08, 0.17), Vector3(-0.47, 0.72, 0.0), graphite)
	_add_box(robot, "WristRight", Vector3(0.16, 0.08, 0.17), Vector3(0.47, 0.72, 0.0), graphite)
	_add_box(robot, "HandLeft", Vector3(0.17, 0.16, 0.16), Vector3(-0.47, 0.61, 0.05), graphite)
	_add_box(robot, "HandRight", Vector3(0.17, 0.16, 0.16), Vector3(0.47, 0.61, 0.05), graphite)

	# Head, visor and dorsal pack; the crown top is exactly y=1.85.
	_add_box(robot, "Neck", Vector3(0.20, 0.10, 0.20), Vector3(0.0, 1.57, 0.0), metal)
	_add_box(robot, "HeadCore", Vector3(0.34, 0.28, 0.30), Vector3(0.0, 1.70, 0.0), graphite)
	_add_box(robot, "HelmetSideLeft", Vector3(0.08, 0.27, 0.31), Vector3(-0.20, 1.70, 0.0), armor)
	_add_box(robot, "HelmetSideRight", Vector3(0.08, 0.27, 0.31), Vector3(0.20, 1.70, 0.0), armor)
	_add_box(robot, "HelmetCrown", Vector3(0.42, 0.04, 0.33), Vector3(0.0, 1.83, 0.0), armor_light)
	_add_box(robot, "Visor", Vector3(0.25, 0.16, 0.035), Vector3(0.0, 1.70, 0.17), visor)
	_add_box(robot, "OpticLeft", Vector3(0.055, 0.055, 0.025), Vector3(-0.07, 1.71, 0.195), cyan)
	_add_box(robot, "OpticRight", Vector3(0.055, 0.055, 0.025), Vector3(0.07, 1.71, 0.195), cyan)
	_add_box(robot, "BackpackCore", Vector3(0.49, 0.59, 0.20), Vector3(0.0, 1.28, -0.26), metal)
	_add_box(robot, "BackpackUpper", Vector3(0.40, 0.18, 0.25), Vector3(0.0, 1.55, -0.27), graphite)
	_add_box(robot, "BackpackPanel", Vector3(0.28, 0.36, 0.04), Vector3(0.0, 1.30, -0.39), armor)


func _create_industrial_silhouette(origin: Vector3) -> void:
	var machine := Node3D.new()
	machine.name = "IndustrialSilhouette"
	machine.position = origin
	add_child(machine)
	_add_box(machine, "MachineFoot", Vector3(1.20, 0.18, 0.92), Vector3(0.0, 0.09, 0.0), _materials["graphite"])
	_add_box(machine, "MachineHousing", Vector3(0.92, 0.78, 0.76), Vector3(0.0, 0.56, 0.0), _materials["metal"])
	_add_box(machine, "MachineFrontPanel", Vector3(0.66, 0.48, 0.08), Vector3(0.0, 0.56, 0.42), _materials["graphite"])
	_add_box(machine, "MachineSafetyPlate", Vector3(0.70, 0.13, 0.09), Vector3(0.0, 0.32, 0.48), _materials["armor"])
	_add_box(machine, "MachineTopArmor", Vector3(0.96, 0.14, 0.82), Vector3(0.0, 1.02, 0.0), _materials["armor_light"])
	_add_box(machine, "MachineOutputPort", Vector3(0.30, 0.32, 0.30), Vector3(0.0, 1.24, 0.16), _materials["graphite"])
	_add_box(machine, "MachineStatusLight", Vector3(0.10, 0.09, 0.035), Vector3(0.0, 0.58, 0.47), _materials["cyan"])
