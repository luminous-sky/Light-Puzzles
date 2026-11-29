extends FocusButton

@export_file("*.tscn") var levels_scene: String = ""


func _ready() -> void:
	super._ready()
	
	if not levels_scene:
		printerr("No levels scene was set!")
		disabled = true
		
		return


func _on_pressed() -> void:
	if Transition.is_changing_scene():
		return
	
	Transition.transition_scene(levels_scene)
