extends CanvasLayer

@onready var dialogue: Control = $Dialogue


func _ready() -> void:
	dialogue.visible = false


## Begins playing a dialogue file.
func play_dialogue(filename: StringName) -> void:
	var file: FileAccess = FileAccess.open(filename, FileAccess.READ)
	
	while not file.eof_reached():
		var line: String = file.get_line()
		print(line)
