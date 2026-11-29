class_name Levels
extends Control

@export_file("*.tscn") var start_scene: String = ""


func _ready() -> void:
	if start_scene and not SaveData.level_map:
		SaveData.init_level_map(start_scene)
