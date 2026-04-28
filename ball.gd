extends CharacterBody2D


@export var speed = 300.0


func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		
		var collider = collision.get_collider()
		print(collider.name)

		#if collider.name == "Paddle":
			##velocity = position - collider.position
			##velocity = velocity.normalized() * speed
			#var reflect = collision.get_remainder().bounce(collision.get_normal())
			#velocity = velocity.bounce(collision.get_normal())
			#move_and_collide(reflect)
		#else:
		velocity = velocity.bounce(collision.get_normal())

		if collider.name.contains("Brick"):
			collider.queue_free()
			velocity *= 1.1
			# Global.score += 1
