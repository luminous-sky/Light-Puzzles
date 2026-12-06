class_name ColorWheel
extends Control


## The modulation color to use for disabled colors.
@export var dark_color: Color = Color.BLACK

## The modulation color to use for enabled colors.
@export var light_color: Color = Color.WHITE


@onready var textures: Dictionary[ColorModel.RGB, TextureRect] = {
	ColorModel.RGB.RED: $Colors/Red,
	ColorModel.RGB.GREEN: $Colors/Green,
	ColorModel.RGB.BLUE: $Colors/Blue,
	ColorModel.RGB.YELLOW: $Colors/Yellow,
	ColorModel.RGB.MAGENTA: $Colors/Magenta,
	ColorModel.RGB.CYAN: $Colors/Cyan,
	ColorModel.RGB.WHITE: $Colors/White,
}


## Updates the current color on the color wheel.
func update_color(new_color: ColorModel.RGB) -> void:
	clear_color()
	
	var rgb_components: Array[ColorModel.RGB] = ColorModel.split_rgb(new_color)
	for component in rgb_components:
		if component == ColorModel.RGB.NONE:
			continue
		
		var texture: TextureRect = textures[component]
		texture.modulate = light_color


## Clears the current color on the color wheel.
func clear_color() -> void:
	for texture: TextureRect in textures.values():
		texture.modulate = dark_color
