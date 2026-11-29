class_name Level
extends Node2D

@export var level_exit: BaseExit = null


func _ready() -> void:
	if not SaveData.level_map:
		SaveData.init_level_map()
	
	if not level_exit:
		printerr("Level is missing an exit! This level will not be indexed.")
		return
	
	SaveData.update_latest_level(
		SaveData.level_uid_map[name]
	)
