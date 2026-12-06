extends Status

@onready var cur_color_wheel: ColorWheel = $HBoxContainer/Current/ColorWheel
@onready var exp_color_wheel: ColorWheel = $HBoxContainer/Expected/ColorWheel


func initialize_status(node: Node2D) -> void:
	if not node is LightDetector:
		return
	
	node = node as LightDetector
	
	cur_color_wheel.update_color(node.seen_color as ColorModel.RGB)
	exp_color_wheel.update_color(node.expected_color as ColorModel.RGB)
