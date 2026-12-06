class_name Splitter
extends RigidBody2D

## How many lasers will be output from this splitter.
@export_range(2, 3, 1) var output_amount: int = 2

const LASER_SPACING: float = 10.0

var lasers: Array[LaserPointer] = []
var outputs: Array[LaserPointer] = []

var lengths: Dictionary[LaserPointer, float] = {}

@onready var output: LaserPointer = $Output


func _ready() -> void:
	var middle_offset = (LASER_SPACING / 2) * (output_amount-1)
	
	for i in range(output_amount):
		var output_laser = output.duplicate()
		
		output_laser.position.x = LASER_SPACING*i - middle_offset
		
		add_child(output_laser)
		outputs.append(output_laser)
	
	output.queue_free()


## Adjusts the output lasers based on what colors currently interact with the splitter.
## Returns each raycast's collided object or an empty array if there were no collisions.
func update_laser(laser: LaserPointer, new_len: float) -> Array[Object]:
	if laser:
		if laser not in lasers:
			lasers.append(laser)
		
		lengths[laser] = new_len
	
	var color_sum = ColorModel.RGB.NONE
	for laser_ptr in lasers:
		color_sum = ColorModel.add_rgb(color_sum, laser_ptr.color as ColorModel.RGB)
	
	var collisions: Array[Object] = []
	
	var max_len = lengths.values().max()
	for i in range(output_amount):
		outputs[i].enabled = true
		outputs[i].visible = true
		outputs[i].update_raycast_length(max_len)
		
		var raycast: RayCast2D = outputs[i].get_node("RayCast")
		collisions.append(raycast.get_collider())
		
		if outputs[i].color == (color_sum as LaserColor.LASER_COLOR):
			continue
		
		outputs[i].color = (color_sum as LaserColor.LASER_COLOR)
		outputs[i].update_laser_color()
	
	return collisions


## Removes a laser from this mirror.
func remove_laser(laser: LaserPointer) -> void:
	if laser not in lasers:
		return
	
	lasers.remove_at(
		lasers.find(laser)
	)
	lengths.erase(laser)
	
	if lasers:
		update_laser(null, 0.0)
	else:
		for i in range(output_amount):
			outputs[i].enabled = false
			outputs[i].visible = false
