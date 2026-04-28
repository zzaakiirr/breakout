extends Node2D


const BRICKS_PER_ROW = 1
const BRICKS_ROWS = 1
const BRICKS_PADDING = 2
const BRICK_HEIGHT = 32

@export var brick_scene: PackedScene

var screen_size: Vector2i
var health : int = 3
var score : int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_window().size
	start_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if get_tree().get_nodes_in_group("bricks").size() == 0:
		start_game()

	if $Ball.velocity.is_zero_approx() and event.is_action_pressed("ui_accept"):
		pass_ball()
		


func pass_ball() -> void:
	var x = randi_range(-200, 200)
	$Ball.velocity = Vector2(x, -$Ball.speed)


func start_game() -> void:
	$Ball.show()
	$Paddle.movable = true
	$GameOverLabel.hide()

	generate_bricks()
	reset_ball()

	health = 3
	$HealthLabel.text = "HEALTH: " + str(health)

	score = 0
	$ScoreLabel.text = "SCORE: " + str(score)


func generate_bricks() -> void:
	var left_offset = $LeftWall.get_node("CollisionShape2D").shape.size.x
	var right_offset = $RightWall.get_node("CollisionShape2D").shape.size.x
	var top_offset = $Ceiling.position.y + $Ceiling.get_node("CollisionShape2D").shape.size.x

	var available_width = screen_size.x - left_offset - right_offset
	var brick_width = available_width / BRICKS_PER_ROW - 2.2 # No idea where 2.2 comes from, it just works... - (BRICKS_PADDING * (BRICKS_PER_ROW - 1))

	for row in range(BRICKS_ROWS):
		var x = left_offset + BRICKS_PADDING
		var y = top_offset + row * BRICK_HEIGHT + BRICKS_PADDING

		for col in range(BRICKS_PER_ROW):
			var brick = brick_scene.instantiate()
			print("added a brick")
			brick.add_to_group("bricks")

			brick.position.x = x
			brick.position.y = y

			brick.get_node("ColorRect").size =  Vector2(brick_width, BRICK_HEIGHT)
			brick.get_node("CollisionShape2D").shape.size = Vector2(brick_width, BRICK_HEIGHT)

			add_child(brick)
			brick.name = "Brick"
			
			x += brick_width + BRICKS_PADDING

		top_offset += BRICKS_PADDING


func stop_game() -> void:
	$Paddle.movable = false
	$GameOverLabel.show()
	$Ball.hide()


func reset_ball() -> void:
	$Ball.position.x = screen_size.x / 2
	$Ball.position.y = $Paddle.position.y - 50
	$Ball.velocity = Vector2.ZERO


func _on_ball_missed() -> void:
	health -= 1
	$HealthLabel.text = "HEALTH: " + str(health)
	
	if health == 0:
		stop_game()
	else:
		reset_ball()


func _on_ball_hit_brick(brick: Variant) -> void:
	remove_child(brick)
	brick.queue_free()

	score += 1
	$ScoreLabel.text = "SCORE: " + str(score)
	
	var bricks_size = get_tree().get_nodes_in_group("bricks").size()
	if bricks_size == 0:
		stop_game()
	else:
		accelerate_ball()


func accelerate_ball() -> void:
	$Ball.velocity *= 1.1
	$Ball.velocity.y = min($Ball.velocity.y, $Ball.max_speed)
