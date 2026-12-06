extends CanvasLayer

const SECONDS_PER_CHAR: float = 0.08

@onready var autoplay_timer: Timer = $AutoplayTimer
@onready var dialogue: Control = $Dialogue
@onready var text: Label = $Dialogue/Margins/Background/Text


var lines: Array[String] = []
var visible_tween: Tween = null
var tween_length: float = 0.0


func _ready() -> void:
	dialogue.visible = false


## Begins playing a dialogue file.
func play_dialogue(filename: StringName) -> void:
	var file: FileAccess = FileAccess.open(filename, FileAccess.READ)
	
	while not file.eof_reached():
		var line: String = file.get_line()
		if line.is_empty():
			continue
		
		lines.append(line)
	
	dialogue.visible = true
	play_next_line()

## Stops the currently playing dialogue.
func stop_dialogue() -> void:
	if not lines:
		return
	
	lines = []
	visible_tween.kill()
	visible_tween = null
	tween_length = 0.0
	
	dialogue.visible = false


## Plays the dialogue's next line.
## Returns whether the dialogue finished.
func play_next_line() -> bool:
	if len(lines) == 0:
		return true
	
	var line: String = lines.pop_front()
	
	text.text = line
	text.visible_ratio = 0.0
	
	tween_length = SECONDS_PER_CHAR * len(line)
	
	visible_tween = text.create_tween()
	visible_tween.tween_property(text, "visible_ratio", 1.0, tween_length)
	visible_tween.tween_callback(_handle_autoplay_timer)
	
	return (len(lines) == 0)


func _handle_autoplay_timer() -> void:
	autoplay_timer.start()


func _on_autoplay_timer_timeout() -> void:
	if len(lines) > 0:
		play_next_line()
	else:
		dialogue.visible = false


func _on_dialogue_gui_input(event: InputEvent) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	# Skip autoplay timer
	if not autoplay_timer.is_stopped():
		autoplay_timer.stop()
		_on_autoplay_timer_timeout()
		return
	
	# Skip dialogue tween
	if visible_tween:
		visible_tween.pause()
		visible_tween.custom_step(tween_length+1.0)
		visible_tween.kill()
		
		_handle_autoplay_timer()
