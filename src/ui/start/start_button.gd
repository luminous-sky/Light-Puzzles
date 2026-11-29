extends FocusButton

@export_file("*.tscn") var start_scene: String = ""

## Whether the start button should start as the focused button.
@export var first_focus: bool = true


func _ready() -> void:
	super._ready()
	
	if not start_scene:
		printerr("No start scene was set!")
		disabled = true
		
		return
	
	SaveData.init_level_map(start_scene)
	
	if first_focus:
		grab_focus()


func _on_pressed() -> void:
	if Transition.is_changing_scene():
		return
	
	Transition.transition_scene(start_scene, 2.0)
