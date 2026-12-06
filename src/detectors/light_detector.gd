class_name LightDetector
extends Gate

signal light_detected
signal light_removed


@export var show_output: bool = true

@export var expected_color: LaserColor.LASER_COLOR = LaserColor.LASER_COLOR.NONE
@export var output_color: LaserColor.LASER_COLOR = LaserColor.LASER_COLOR.NONE

var seen_color: LaserColor.LASER_COLOR = LaserColor.LASER_COLOR.NONE

var detected: bool = false


## The interact UI to use to display information about the detector.
@export var interact_ui: Interact = null


func _ready() -> void:
	if not interact_ui:
		print("Missing interact UI in add gate!")
	
	$ExpectedColor.color = expected_color
	$ExpectedColor.update_color()
	
	super._ready()


func get_output() -> LaserColor.LASER_COLOR:
	var res: ColorModel.RGB = ColorModel.RGB.NONE
	
	for laser: LaserPointer in lasers:
		var c: LaserColor.LASER_COLOR = laser.color
		if c not in ColorModel.RGB.values():
			detected = false
			continue
		
		res = ColorModel.add_rgb(res, c as ColorModel.RGB)
	
	if res not in LaserColor.LASER_COLOR.values():
		print("Unimplemented output color!")
		return LaserColor.LASER_COLOR.NONE
	
	var res_conv: LaserColor.LASER_COLOR = res as LaserColor.LASER_COLOR
	seen_color = res_conv
	if res_conv != expected_color:
		if detected:
			light_removed.emit()
			detected = false
		
		enabled = false
		return LaserColor.LASER_COLOR.NONE 
	
	light_detected.emit()
	detected = true
	
	enabled = show_output
	return output_color


func _on_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if not event.is_action_pressed("interact"):
		return
	
	if interact_ui:
		interact_ui.set_current_node(self)


func _on_mouse_entered() -> void:
	$SelectSprite.visible = true


func _on_mouse_exited() -> void:
	$SelectSprite.visible = false
