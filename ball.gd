extends CharacterBody2D


@export var speed = 300.0


func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var collider = collision.get_collider()
		print(collider.name)
		if collider.name.contains("Brick"):
			collider.queue_free()
			velocity *= 1.3
			# Global.score += 1
