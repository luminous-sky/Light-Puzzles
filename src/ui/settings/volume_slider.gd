extends HSlider

## The minimum offset of the audio.
@export var min_offset: float = -10.0

## The maximum offset of the audio.
@export var max_offset: float = 5.0

var total_offset = abs(max_offset - min_offset)

## The audio bus name.
@export var audio_bus_name: StringName = "Master"


@onready var main_volume: int = AudioServer.get_bus_index(audio_bus_name)


func _ready() -> void:
	var start_db: float = AudioServer.get_bus_volume_db(main_volume)
	value = 100 * (clamp(start_db, min_offset, max_offset) - min_offset) / total_offset


func _on_value_changed(new_value: float) -> void:
	if new_value == min_value:
		AudioServer.set_bus_mute(main_volume, true)
	elif AudioServer.is_bus_mute(main_volume):
		AudioServer.set_bus_mute(main_volume, false)
	
	var new_db: float = ((new_value / 100) * total_offset) + min_offset
	AudioServer.set_bus_volume_db(main_volume, new_db)
