extends KlvState

const Player := preload("res://demo/player.gd")

@export var speed: float = 230.0


func physics_update(_delta: float) -> void:
	var player := actor as Player
	var direction := player.move_input()
	if direction == Vector2.ZERO:
		transition_to(&"Idle")
		return
	player.facing = direction.normalized()
	player.velocity = direction * speed


func handle_input(event: InputEvent) -> void:
	var player := actor as Player
	if not player.frozen and player.is_dash_event(event):
		transition_to(&"Dash")
