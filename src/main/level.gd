class_name Level
extends Node2D

@export var level_exit: BaseExit = null


func _ready() -> void:
	if not level_exit:
		printerr("Level is missing an exit! This level will not be indexed.")
