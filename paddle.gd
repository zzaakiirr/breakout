extends CharacterBody2D

@export var speed: int = 800

var movable = true

func _physics_process(_delta: float) -> void:
	if not movable:
		return

	var direction = Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed
	move_and_slide()
