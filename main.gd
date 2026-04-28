extends Node2D


const BRICKS_PER_ROW = 10
const BRICKS_ROWS = 5
const BRICKS_PADDING = 2
const BRICK_HEIGHT = 32.0

@export var brick_scene: PackedScene
@export var max_health : int = 3

var screen_size: Vector2i
var score : int = 0
var health : int
var game_over : bool = false


func _ready() -> void:
	screen_size = get_window().size
	reset_game()


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_accept"):
		if game_over:
			reset_game()
		elif $Ball.velocity.is_zero_approx():
			pass_ball()


func pass_ball() -> void:
	var x = randi_range(-200, 200)
	$Ball.velocity = Vector2(x, -$Ball.speed)


func reset_game() -> void:
	game_over = false

	$Ball.show()
	$Paddle.movable = true
	$GameOverLabel.hide()

	generate_bricks()
	reset_ball()

	set_health(max_health)
	set_score(0)


func generate_bricks() -> void:
	get_tree().call_group("bricks", "queue_free")

	var left_offset = $LeftWall.get_node("CollisionShape2D").shape.size.x
	var right_offset = $RightWall.get_node("CollisionShape2D").shape.size.x
	var top_offset = $Ceiling.position.y + $Ceiling.get_node("CollisionShape2D").shape.size.x

	var available_width = screen_size.x - left_offset - right_offset
	var brick_width = available_width / BRICKS_PER_ROW - 2.2 # No idea where 2.2 comes from, it just works... - (BRICKS_PADDING * (BRICKS_PER_ROW - 1))

	for row in range(BRICKS_ROWS):
		var x = left_offset + BRICKS_PADDING
		var y = top_offset + row * BRICK_HEIGHT + BRICKS_PADDING
		var color = Color(randf(), randf(), randf())

		for col in range(BRICKS_PER_ROW):
			var brick = generate_brick(x, y, color, brick_width, BRICK_HEIGHT)
			add_child(brick)

			x += brick_width + BRICKS_PADDING

		top_offset += BRICKS_PADDING


func generate_brick(x: float, y: float, color: Color, width: float, height: float = BRICK_HEIGHT) -> StaticBody2D:
	var brick = brick_scene.instantiate()
	brick.add_to_group("bricks")

	brick.position.x = x
	brick.position.y = y

	var color_rect = brick.get_node("ColorRect")
	color_rect.size = Vector2(width, height)
	color_rect.color = color

	var collision_shape = brick.get_node("CollisionShape2D")
	collision_shape.shape.size = Vector2(width, height)
	collision_shape.position = Vector2(width / 2.0, height / 2.0)

	return brick


func stop_game() -> void:
	game_over = true

	$Paddle.movable = false
	$GameOverLabel.show()

	$Ball.velocity = Vector2.ZERO
	$Ball.hide()


func reset_ball() -> void:
	$Ball.position.x = screen_size.x / 2.0
	$Ball.position.y = $Paddle.position.y - 50
	$Ball.velocity = Vector2.ZERO


func _on_ball_missed() -> void:
	set_health(health - 1)

	if health == 0:
		stop_game()
	else:
		reset_ball()


func _on_ball_hit_brick(brick: Variant) -> void:
	remove_child(brick)
	brick.queue_free()

	set_score(score + 1)

	var bricks_size = get_tree().get_nodes_in_group("bricks").size()
	if bricks_size == 0:
		stop_game()
	else:
		accelerate_ball()


func accelerate_ball() -> void:
	$Ball.velocity *= 1.1
	$Ball.velocity.y = min($Ball.velocity.y, $Ball.max_speed)


func set_score(value) -> void:
	score = value
	$ScoreLabel.text = "SCORE: " + str(value)


func set_health(value) -> void:
	health = value
	$HealthLabel.text = "HEALTH: " + str(health)
