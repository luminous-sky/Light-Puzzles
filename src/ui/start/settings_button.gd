extends FocusButton

@onready var settings: Control = $"../Settings"


func _on_pressed() -> void:
	settings.visible = true
