extends StaticBody2D


@export var start_shape: CollisionShape2D = null
@export var end_shape: CollisionShape2D = null
@export var left_shape: CollisionShape2D = null
@export var right_shape: CollisionShape2D = null

# Nodes to ignore collision with
static var ignore_collision: Array[Node2D] = []


func _ready() -> void:
	if not start_shape or not end_shape or not left_shape or not right_shape:
		printerr("Invalid track bounds!")
		queue_free()
	
	var offset: Vector2 = $End.global_position - $Start.global_position
	$TrackSprite.region_rect.size.x = offset.length()
