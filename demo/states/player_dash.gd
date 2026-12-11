extends KlvState
## A short burst. The guards show how a state refuses to start or to stop.

const Player := preload("res://demo/player.gd")

@export var speed: float = 720.0
@export var duration: float = 0.18
@export var cooldown_msec: int = 450

var _left: float = 0.0
var _ready_at: int = 0


func can_enter(_previous: StringName) -> bool:
	return Time.get_ticks_msec() >= _ready_at


func can_exit(_next: StringName) -> bool:
	return _left <= 0.0


func enter(_message: Dictionary) -> void:
	var player := actor as Player
	_left = duration
	player.velocity = player.facing * speed


func exit() -> void:
	_ready_at = Time.get_ticks_msec() + cooldown_msec


func physics_update(delta: float) -> void:
	_left -= delta
	if _left <= 0.0:
		transition_to(&"Idle")
