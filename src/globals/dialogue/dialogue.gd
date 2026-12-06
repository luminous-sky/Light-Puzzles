extends CanvasLayer

const SECONDS_PER_CHAR: float = 0.08

@onready var autoplay_timer: Timer = $AutoplayTimer
@onready var dialogue: Control = $Dialogue
@onready var text: Label = $Dialogue/Margins/Background/Text


var lines: Array[String] = []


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


## Plays the dialogue's next line.
## Returns whether the dialogue finished.
func play_next_line() -> bool:
	if len(lines) == 0:
		return true
	
	var line: String = lines.pop_front()
	
	text.text = line
	text.visible_ratio = 0.0
	
	var visible_tween = text.create_tween()
	visible_tween.tween_property(text, "visible_ratio", 1.0, SECONDS_PER_CHAR * len(line))
	visible_tween.tween_callback(_handle_autoplay_timer)
	
	return (len(lines) == 0)


func _handle_autoplay_timer() -> void:
	autoplay_timer.start()


func _on_autoplay_timer_timeout() -> void:
	if len(lines) > 0:
		play_next_line()
	else:
		dialogue.visible = false
