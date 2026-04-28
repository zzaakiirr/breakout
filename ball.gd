extends CharacterBody2D


@export var speed = 300.0
@export var max_speed = 900

signal missed
signal hit_brick(brick)


func _physics_process(delta: float) -> void:
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
		var collider = collision.get_collider()
		if collider.name.contains("Brick"):
			hit_brick.emit(collider)


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	missed.emit()
