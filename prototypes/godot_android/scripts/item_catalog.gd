extends RefCounted
## Stable gameplay item IDs and the approved first mining-product mapping.
## Display names are resolved through name_key; they are never used as save IDs.

const ITEM_DEFINITIONS: Dictionary = {
	"stone": {
		"name_key": "ITEM_STONE_NAME",
		"mineral_deposit": false
	},
	"coal": {
		"name_key": "ITEM_COAL_NAME",
		"mineral_deposit": true
	},
	"copper_ore": {
		"name_key": "ITEM_COPPER_ORE_NAME",
		"mineral_deposit": true
	},
	"iron_ore": {
		"name_key": "ITEM_IRON_ORE_NAME",
		"mineral_deposit": true
	}
}

# Only approved, player-obtainable voxel products belong here.
# Dirt and gravel remain visual/test blocks and intentionally have no item mapping.
const VOXEL_PRODUCTS: Dictionary = {
	1: "stone",
	4: "coal",
	5: "copper_ore",
	6: "iron_ore"
}


func has_item(item_id: String) -> bool:
	return ITEM_DEFINITIONS.has(item_id)


func get_item_definition(item_id: String) -> Dictionary:
	if not ITEM_DEFINITIONS.has(item_id):
		return {}
	return (ITEM_DEFINITIONS[item_id] as Dictionary).duplicate(true)


func get_item_ids() -> Array:
	var item_ids: Array = ITEM_DEFINITIONS.keys()
	item_ids.sort()
	return item_ids


func is_mineral_deposit_resource(item_id: String) -> bool:
	if not ITEM_DEFINITIONS.has(item_id):
		return false
	return bool((ITEM_DEFINITIONS[item_id] as Dictionary).get("mineral_deposit", false))

func get_product_for_voxel(voxel_id: int) -> String:
	return str(VOXEL_PRODUCTS.get(voxel_id, ""))


func get_voxel_product_map() -> Dictionary:
	return VOXEL_PRODUCTS.duplicate(true)
