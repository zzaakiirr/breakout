extends Node2D


const BRICKS_PER_ROW = 10
const BRICKS_ROWS = 5
const BRICKS_PADDING = 2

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
		$Ball.velocity = Vector2(400, -$Ball.speed)


func start_game() -> void:
	$Paddle.movable = true
	generate_bricks()


func generate_bricks() -> void:
	var left_offset = $LeftWall.get_node("CollisionShape2D").shape.size.x
	var right_offset = $RightWall.get_node("CollisionShape2D").shape.size.x
	var top_offset = $Ceiling.get_node("CollisionShape2D").shape.size.x

	var available_width = screen_size.x - left_offset - right_offset
	var brick_width = available_width / BRICKS_PER_ROW # - (BRICKS_PADDING * (BRICKS_PER_ROW - 1))
	var brick_height = 32
	
	print(brick_height)

	for row in range(BRICKS_ROWS):
		var x = left_offset + BRICKS_PADDING
		var y = top_offset + row * brick_height + BRICKS_PADDING
		top_offset += BRICKS_PADDING
		print("row: " + str(row) + "; x: " + str(y) + "; y = " + str(y))
		for col in range(BRICKS_PER_ROW):
			var brick = brick_scene.instantiate()

			brick.position.x = x
			brick.position.y = y
			brick.get_node("ColorRect").size =  Vector2(brick_width, brick_height)
			brick.get_node("CollisionShape2D").shape.size = Vector2(brick_width, brick_height)
			add_child(brick)
			brick.name = "Brick"
			print(brick.position)
			
			x += brick_width + BRICKS_PADDING


func stop_game() -> void:
	$Paddle.movable = false


func _on_brick_hit(brick) -> void:
	print("here")
	brick.hide()
