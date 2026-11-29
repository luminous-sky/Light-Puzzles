extends Node

## Keys used to access values in the game's data dictionary.
enum DATA_KEYS {
	COMPLETED_LEVELS,
	CURRENT_LEVEL,
}

## The current game's data.
var current_data: Dictionary[DATA_KEYS, Variant] = {}


# NOTE: This uses resource UIDs
## A dictionary mapping levels to their name and next level.
## Initialized using init_level_map.
var level_map: Dictionary[String, Array] = {}

## A dictionary mapping level names to their resource UID.
## Initialized using init_level_map.
var level_uid_map: Dictionary[String, String] = {}

## The starting level in the map.
var start_level_in_map: String = ""

## Initializes the level maps.
func init_level_map(start_level: String) -> void:
	start_level_in_map = start_level
	
	level_map = _generate_level_map(start_level)
	for uid: String in level_map:
		var level_name: StringName = level_map[uid][0]
		level_uid_map[level_name] = uid


## Generates a dictionary mapping levels to their name and next level.
func _generate_level_map(start_level: String) -> Dictionary[String, Array]:
	var res: Dictionary[String, Array] = {}
	
	var cur_level: String = start_level
	while cur_level:
		var loaded: Node = load(cur_level).instantiate(PackedScene.GEN_EDIT_STATE_DISABLED)
		if loaded is not Level:
			cur_level = ""
			break
		
		var next_level: String = loaded.level_exit.next_scene
		res[cur_level] = [loaded.name, next_level]
		cur_level = next_level
	
	return res
