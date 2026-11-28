extends Sprite2D


## Offsets for this sprite's region rectangle.
const SPRITE_OFFSETS: Dictionary[LaserColor.LASER_COLOR, int] = {
	LaserColor.LASER_COLOR.NONE: 0,
	LaserColor.LASER_COLOR.RED: 1,
	LaserColor.LASER_COLOR.GREEN: 2,
	LaserColor.LASER_COLOR.BLUE: 3,
	LaserColor.LASER_COLOR.YELLOW: 4,
	LaserColor.LASER_COLOR.MAGENTA: 5,
	LaserColor.LASER_COLOR.CYAN: 6,
	LaserColor.LASER_COLOR.WHITE: 7,
}

## The color to be displayed.
@export var color: LaserColor.LASER_COLOR = LaserColor.LASER_COLOR.NONE


func _ready() -> void:
	update_color()


## Changes the displayed color.
func update_color() -> void:
	if color not in SPRITE_OFFSETS:
		print("Unimplemented display color!")
		return
	
	var base_offset = SPRITE_OFFSETS[color]
	region_rect.position = Vector2(
		8.0 * (base_offset % 4),
		16.0 * (base_offset / 4)
	)
