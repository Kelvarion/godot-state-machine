extends KlvState

const Player := preload("res://demo/player.gd")


func enter(_message: Dictionary) -> void:
	(actor as Player).velocity = Vector2.ZERO


func physics_update(_delta: float) -> void:
	if (actor as Player).move_input() != Vector2.ZERO:
		transition_to(&"Walk")


func handle_input(event: InputEvent) -> void:
	var player := actor as Player
	if not player.frozen and player.is_dash_event(event):
		transition_to(&"Dash")
