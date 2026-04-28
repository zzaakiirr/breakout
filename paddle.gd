extends CharacterBody2D

@export var speed: int = 800

var movable = true

func _physics_process(_delta: float) -> void:
	if not movable:
		return

	var direction = 0

	if Input.is_action_pressed("ui_left"):
		direction += -1
	elif Input.is_action_pressed("ui_right"):
		direction += 1

	velocity.x = direction * speed
	move_and_slide()
