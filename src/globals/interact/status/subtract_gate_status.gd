extends Status

@onready var in_color_wheel: ColorWheel = $HBoxContainer/Removed/ColorWheel
@onready var out_color_wheel: ColorWheel = $HBoxContainer/Remaining/ColorWheel
@onready var output_color: ColorRect = $OutputColor


static var ui_colors: Dictionary[ColorModel.RGB, Color] = {
	ColorModel.RGB.NONE: Color.from_rgba8(0, 0, 0),
	ColorModel.RGB.RED: Color.from_rgba8(255, 44, 44),
	ColorModel.RGB.GREEN: Color.from_rgba8(47, 215, 93),
	ColorModel.RGB.BLUE: Color.from_rgba8(46, 135, 215),
	ColorModel.RGB.YELLOW: Color.from_rgba8(255, 210, 0),
	ColorModel.RGB.MAGENTA: Color.from_rgba8(255, 0, 255),
	ColorModel.RGB.CYAN: Color.from_rgba8(0, 255, 230),
	ColorModel.RGB.WHITE: Color.from_rgba8(233, 233, 233),
}


func initialize_status(node: Node2D) -> void:
	if not node is SubtractGate:
		return
	
	node = node as SubtractGate
	
	in_color_wheel.update_color(ColorModel.invert_rgb(node.color as ColorModel.RGB))
	out_color_wheel.update_color(node.color as ColorModel.RGB)
	output_color.color = ui_colors[node.color as ColorModel.RGB]
