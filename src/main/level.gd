class_name Level
extends Node2D

@export var level_exit: BaseExit = null

@export_file("*.txt") var intro_dialogue_file: String = ""


func _ready() -> void:
	if not SaveData.level_map:
		SaveData.init_level_map()
	
	if intro_dialogue_file:
		Dialogue.play_dialogue(intro_dialogue_file)
	
	if not level_exit:
		printerr("Level is missing an exit! This level will not be indexed.")
		return
	
	SaveData.update_latest_level(
		SaveData.level_uid_map[name]
	)
