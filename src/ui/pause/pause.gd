extends Control

@export_file("*.tscn") var main_menu: String = ""


func _ready() -> void:
	if not main_menu:
		printerr("No main menu was set!")
	
	$MenuBackground.visible = false
	$Shadow.visible = false


func _on_button_pressed() -> void:
	get_tree().paused = true
	$MenuBackground.visible = true
	$Shadow.visible = true


func _on_resume_pressed() -> void:
	$MenuBackground.visible = false
	$Shadow.visible = false
	get_tree().paused = false


func _on_restart_pressed() -> void:
	$MenuBackground.visible = false
	$Shadow.visible = false
	get_tree().paused = false
	get_tree().reload_current_scene()


func _on_menu_pressed() -> void:
	$MenuBackground.visible = false
	$Shadow.visible = false
	get_tree().paused = false
	
	if not main_menu:
		printerr("No main menu was set!")
		return
	
	Transition.transition_scene(main_menu)


func _on_volume_pressed() -> void:
	$Settings.visible = true
