class_name LaserPointer
extends RigidBody2D


## The maximum length the laser can travel.
@export var max_length: float = 512.0

## The color this laser pointer should output.
@export var color: LaserColor.LASER_COLOR = LaserColor.LASER_COLOR.NONE

## Whether this laser pointer is enabled.
@export var enabled: bool = true


## The current gate that this laser pointer hits.
## For Gate subclasses, this is unused.
var current_gate: Gate = null

## The current reflector that this laser pointer hits.
var current_reflector: Reflector = null

## The current splitter that this laser pointer hits.
var current_splitter: Splitter = null


## The original target position of the RayCast2D.
@onready var original_target: Vector2 = $RayCast.target_position.normalized()


func _ready() -> void:
	var raycast_target: Vector2 = max_length * original_target
	$RayCast.target_position = raycast_target
	
	$LaserColor.color = color
	$LaserColor.update_color()
	
	# Avoid colliding with the parent as necessary
	var parent_node = get_parent()
	if parent_node is RigidBody2D:
		$RayCast.add_exception(parent_node)


func _physics_process(_delta: float) -> void:
	_update_length()


## Updates the RayCast2D's length.
func update_raycast_length(new_len: float) -> void:
	$RayCast.target_position = new_len * original_target


## Refreshes this laser pointer's color.
func update_laser_color() -> void:
	$LaserColor.color = color
	$LaserColor.update_color()


## Cleans up this laser pointer for deletion.
func clean_up() -> void:
	if current_gate:
		current_gate.remove_laser(self)
	
	if current_reflector:
		current_reflector.remove_laser(self)
	
	if current_splitter:
		current_splitter.remove_laser(self)


## Updates the laser's length based to either max_length or to the RayCast2D's target.
## Returns the new laser length.
func _update_length() -> float:
	if not enabled:
		$LaserColor.set_length(0.0)
		
		if current_gate:
			current_gate.remove_laser(self)
			current_gate = null
		
		if current_reflector:
			current_reflector.remove_laser(self)
			current_reflector = null
		
		return 0.0
	
	var length: float = 0.0
	if not $RayCast.is_colliding():
		length = max_length
		
		if current_gate:
			current_gate.remove_laser(self)
			current_gate = null
		elif current_reflector:
			current_reflector.remove_laser(self)
			current_reflector = null
		elif current_splitter:
			current_splitter.remove_laser(self)
			current_splitter = null
	else:
		var offset: Vector2 = $RayCast.get_collision_point() - $RayCast.global_position
		length = offset.length()
		
		var end_object: Object = $RayCast.get_collider()
		if end_object is Reflector:
			current_reflector = end_object
			end_object.update_laser(
				self, $RayCast.get_collision_point(), max_length - length
			)
		elif end_object is Splitter:
			current_splitter = end_object
			end_object.update_laser(self, max_length - length)
		elif end_object is Gate:
			current_gate = end_object
			current_gate.add_laser(self)
			current_gate.update_laser(self)
		elif current_gate and end_object != current_gate:
			current_gate.remove_laser(self)
			current_gate = null
		elif current_reflector and end_object != current_reflector:
			current_reflector.remove_laser(self)
			current_reflector = null
		elif current_splitter and end_object != current_splitter:
			current_splitter.remove_laser(self)
			current_splitter = null
	
	$LaserColor.set_length(length)
	
	return length
