# Breakout

A small Breakout clone built while learning Godot.

## Requirements

- Godot 4.6 or newer

## Running

1. Open Godot.
2. Import this folder as a project.
3. Run the main scene.

The configured main scene is `main.tscn`.

## Controls

- Move left: Left arrow
- Move right: Right arrow
- Launch or restart: Enter / Space

## Gameplay

Break all bricks with the ball while keeping it above the bottom of the screen. The player has three health points by default. The game stops when health reaches zero or when all bricks are cleared.

## Project Structure

- `main.tscn` / `main.gd`: game setup, score, health, brick generation, and restart flow
- `ball.tscn` / `ball.gd`: ball movement, collision handling, and miss detection
- `paddle.tscn` / `paddle.gd`: player paddle movement
- `brick.tscn`: brick scene instantiated by `main.gd`
- `wall.tscn`: reusable wall scene for the side walls and ceiling

## License

MIT. See `LICENSE`.
