extends Node2D
## Demo character. All of its behaviour is in the states under StateMachine:
## open player.tscn to see them.

const Art := preload("res://demo/art.gd")
const BOUNDS := Rect2(40.0, 130.0, 1200.0, 540.0)
const COLORS := {&"Idle": Color("#ffe3bd"), &"Walk": Color("#b8f0a0"), &"Dash": Color("#ffc25c")}

var velocity := Vector2.ZERO
var facing := Vector2.RIGHT
## Set while a conversation is open.
var frozen := false

@onready var state_machine: KlvStateMachine = $StateMachine


func move_input() -> Vector2:
	if frozen:
		return Vector2.ZERO
	var keys := Vector2(
		float(Input.is_physical_key_pressed(KEY_D)) - float(Input.is_physical_key_pressed(KEY_A)),
		float(Input.is_physical_key_pressed(KEY_S)) - float(Input.is_physical_key_pressed(KEY_W)))
	return (Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down") + keys).limit_length(1.0)


func is_dash_event(event: InputEvent) -> bool:
	var key := event as InputEventKey
	if key != null:
		return key.pressed and not key.echo and key.physical_keycode in [KEY_SHIFT, KEY_SPACE]
	var pad := event as InputEventJoypadButton
	return pad != null and pad.pressed and pad.button_index == JOY_BUTTON_RIGHT_SHOULDER


func _physics_process(delta: float) -> void:
	position = (position + velocity * delta).clamp(BOUNDS.position, BOUNDS.end)


func _process(_delta: float) -> void:
	queue_redraw()


func _draw() -> void:
	var state := state_machine.current_name()
	var left := facing.x < 0.0
	var hop := absf(sin(Time.get_ticks_msec() * 0.013)) * 8.0 if state == &"Walk" else 0.0
	draw_set_transform(Vector2(0, 26), 0.0, Vector2(1.0, 0.4))
	draw_circle(Vector2.ZERO, 24.0, Color(0.1, 0.08, 0.2, 0.4))
	draw_set_transform(Vector2.ZERO)
	if state == &"Dash":
		for i in range(4, 0, -1):
			Art.tile(self, Art.DUNGEON, 112, -facing * 26.0 * i, 4.0, Color(1.0, 0.8, 0.45, 0.5 - i * 0.1), left)
	Art.tile(self, Art.DUNGEON, 112, Vector2(0, -hop), 4.0, Color.WHITE, left)
	Art.words(self, Vector2(-60, -42 - hop), String(state), 21, COLORS.get(state, Color.WHITE), HORIZONTAL_ALIGNMENT_CENTER, 120.0)
