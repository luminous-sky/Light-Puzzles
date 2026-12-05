class_name Splitter
extends RigidBody2D

## How many lasers will be output from this splitter.
@export_range(2, 0, 1, "or_greater") var output_amount: int = 2

var lasers: Array[LaserPointer] = []
var outputs: Array[LaserPointer] = []

@onready var output: LaserPointer = $Output


func _ready() -> void:
	for i in range(output_amount):
		var output_laser = output.duplicate()
		
		output_laser.position.x = 8*i - 4
		
		add_child(output_laser)
		outputs.append(output_laser)


## Adjusts the output lasers based on what colors currently interact with the splitter.
## Returns each raycast's collided object or an empty array if there were no collisions.
func update_laser(laser: LaserPointer, new_len: float) -> Array[Object]:
	if laser not in lasers:
		lasers.append(laser)
	
	var color_sum = ColorModel.RGB.NONE
	for laser_ptr in lasers:
		color_sum = ColorModel.add_rgb(color_sum, laser_ptr.color as ColorModel.RGB)
	
	for i in range(output_amount):
		if outputs[i].color == (color_sum as LaserColor.LASER_COLOR):
			continue
		
		outputs[i].color = (color_sum as LaserColor.LASER_COLOR)
		outputs[i].update_laser_color()
		outputs[i].visible = true
	
	return []


## Removes a laser from this mirror.
func remove_laser(laser: LaserPointer) -> void:
	if laser not in lasers:
		return
	
	lasers.remove_at(
		lasers.find(laser)
	)
