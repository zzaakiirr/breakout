extends Node2D


const BRICKS_PER_ROW = 10
const BRICKS_ROWS = 5
const BRICKS_PADDING = 2
const BRICK_HEIGHT = 32

@export var brick_scene: PackedScene
var screen_size

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_window().size
	start_game()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _input(event: InputEvent) -> void:
	if $Ball.velocity.is_zero_approx() and event.is_action_pressed("ui_accept"):
		var x = randi_range(-200, 200)
		$Ball.velocity = Vector2(x, -$Ball.speed)


func start_game() -> void:
	$Paddle.movable = true
	generate_bricks()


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


func reset_ball() -> void:
	$Ball.position.x = screen_size.x / 2
	$Ball.position.y = $Paddle.position.y - 50
	$Ball.velocity = Vector2.ZERO


func _on_ball_missed() -> void:
	reset_ball()
