extends Node

## Keys used to access values in the game's data dictionary.
enum DATA_KEYS {
	COMPLETED_LEVELS,
	CURRENT_LEVEL,
}

## The current game's data.
var current_data: Dictionary[DATA_KEYS, Variant] = load_data()

func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST:
		save_data()


const SAVE_FILE: StringName = "data.savefile"

## Saves the current data to the save file
func save_data() -> void:
	var json_data: String = JSON.stringify(JSON.from_native(current_data))
	
	var file: FileAccess = FileAccess.open("user://" + SAVE_FILE, FileAccess.WRITE)
	file.store_string(json_data)
	file.close()


## Loads the data stored in the save file
func load_data() -> Dictionary[DATA_KEYS, Variant]:
	var file: FileAccess = FileAccess.open("user://" + SAVE_FILE, FileAccess.READ)
	if file == null:
		return {}
	
	var json_data: String = file.get_as_text()
	file.close()
	
	var data: Dictionary[DATA_KEYS, Variant] = JSON.to_native(JSON.parse_string(json_data))
	
	return data



# Takes in the name of the level
func update_latest_level(level_name: String) -> void:
	if DATA_KEYS.COMPLETED_LEVELS not in current_data:
		current_data[DATA_KEYS.COMPLETED_LEVELS] = []
	
	if DATA_KEYS.CURRENT_LEVEL in current_data:
		var current_set_level: String = current_data[DATA_KEYS.CURRENT_LEVEL]
		if get_earlier_level(current_set_level, level_name) == level_name:
			return
		
		var data: Array = current_data[DATA_KEYS.COMPLETED_LEVELS]
		data.append(
			current_data[DATA_KEYS.CURRENT_LEVEL]
		)
	
	current_data[DATA_KEYS.CURRENT_LEVEL] = level_name


func get_earlier_level(name1: String, name2: String) -> String:
	var cur_level: String = start_level_in_map
	if len(cur_level) == 0:
		return ""
	
	while cur_level in level_map:
		if cur_level == name1:
			return name1
		
		if cur_level == name2:
			return name2
		
		cur_level = level_map[cur_level][1]
	
	return ""


func is_level_completed(level: String) -> bool:
	if not DATA_KEYS.COMPLETED_LEVELS in current_data:
		current_data[DATA_KEYS.COMPLETED_LEVELS] = []
		return false
	
	var completed: Array = current_data[DATA_KEYS.COMPLETED_LEVELS]
	return (completed != null and level in completed)


func is_current_level(level: String) -> bool:
	if not DATA_KEYS.CURRENT_LEVEL in current_data:
		current_data[DATA_KEYS.CURRENT_LEVEL] = start_level_in_map
	
	return level == current_data[DATA_KEYS.CURRENT_LEVEL]


# NOTE: This uses resource UIDs
## A dictionary mapping levels to their name and next level.
## Initialized using init_level_map.
var level_map: Dictionary[String, Array] = {}

## A dictionary mapping level names to their resource UID.
## Initialized using init_level_map.
var level_uid_map: Dictionary[String, String] = {}

# NOTE: This needs to be manually updated!
## The starting level in the map.
var start_level_in_map: String = "uid://ccwe3ywd7pphv"

## Initializes the level maps.
func init_level_map() -> void:
	level_map = _generate_level_map(start_level_in_map)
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
