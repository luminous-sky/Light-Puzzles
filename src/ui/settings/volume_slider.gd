extends HSlider

## The max volume of the audio.
@export var max_offset: float = 5.0

## The audio bus name.
@export var audio_bus_name: StringName = "Master"


@onready var main_volume: int = AudioServer.get_bus_index(audio_bus_name)


func _ready() -> void:
	var start_db: float = AudioServer.get_bus_volume_db(main_volume)
	value = clamp(start_db / max_offset, -max_offset, max_offset)


func _on_value_changed(new_value: float) -> void:
	var new_db: float = (new_value / 100) * max_offset
	AudioServer.set_bus_volume_db(main_volume, new_db)
