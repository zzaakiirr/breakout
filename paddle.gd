extends CharacterBody2D

@export var up_action: String
@export var down_action: String
@export var speed: int = 800

var movable = true

func _physics_process(delta: float) -> void:
	if not movable:
		return

	var direction = 0

	if Input.is_action_pressed(up_action):
		direction += -1
	elif Input.is_action_pressed(down_action):
		direction += 1

	velocity.y = direction * speed
	move_and_slide()
