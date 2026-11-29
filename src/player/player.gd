class_name Player
extends CharacterBody2D


const SPEED: float = 100.0
const SLOW_RATIO: float = 0.6


func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("left", "right", "up", "down")
	if direction:
		velocity = direction.normalized() * SPEED
	else:
		velocity = velocity.lerp(Vector2.ZERO, SLOW_RATIO)
	
	var collided = move_and_slide()
	
	if collided:
		var col: Object = get_last_slide_collision().get_collider()
		if col is not PhysicsObject:
			# NOTE: Pushable objects are RigidBody2D nodes with the "pushable" and "impulse" metadata
			# NOTE: Use linear dampening to control the object's friction
			if col is RigidBody2D and col.get_meta("pushable", false):
				col.apply_central_impulse(velocity.normalized() * col.get_meta("impulse", 0.0))
			
			return
		
		var object: PhysicsObject = col as PhysicsObject
		object.push(velocity)
