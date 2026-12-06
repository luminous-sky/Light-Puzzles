extends CanvasModulate

signal faded_out
signal faded_in

@onready var base_color = color
@onready var shown_color = Color(0, 0, 0, color.a)


# Only used when transition_scene is called
var fade_scene: String = ""
var fade_time: float = 0.0


func is_changing_scene() -> bool:
	return len(fade_scene) > 0


func fade_out(time: float = 1.0) -> void:
	var tween = create_tween()
	tween.tween_property(self, "color", shown_color, time)
	
	tween.play()
	await tween.finished
	faded_out.emit()


func fade_in(time: float = 1.0) -> void:
	var tween = create_tween()
	tween.tween_property(self, "color", base_color, time)
	
	tween.play()
	await tween.finished
	faded_in.emit()


func transition_scene(next_scene: String, time: float = 1.0) -> void:
	Dialogue.stop_dialogue()
	
	fade_scene = next_scene
	fade_time = time
	
	fade_out(time)


func _on_faded_out() -> void:
	get_tree().call_deferred("change_scene_to_file", fade_scene)
	fade_in(fade_time)
	
	fade_scene = ""
	fade_time = 0.0
