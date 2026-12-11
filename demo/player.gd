extends Node2D
## Demo character. All of its behaviour is in the states under StateMachine:
## open player.tscn to see them.

const BOUNDS := Rect2(40.0, 130.0, 1200.0, 540.0)
const COLORS := {&"Idle": Color("#5ad1ff"), &"Walk": Color("#7be495"), &"Dash": Color("#ff9d5c")}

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
	var color: Color = COLORS.get(state, Color.WHITE)
	draw_circle(Vector2(0, 16), 14.0, Color(0, 0, 0, 0.3))
	if state == &"Dash":
		for i in range(1, 5):
			draw_circle(-facing * 17.0 * i, 18.0 - i * 3.0, Color(color, 0.5 - i * 0.1))
	draw_circle(Vector2.ZERO, 19.0, Color("#0b1020"))
	draw_circle(Vector2.ZERO, 16.0, color)
	var side := facing.orthogonal() * 6.0
	draw_circle(facing * 8.0 + side, 3.0, Color("#0b1020"))
	draw_circle(facing * 8.0 - side, 3.0, Color("#0b1020"))
	var font := ThemeDB.fallback_font
	draw_string(font, Vector2(-40, -28), String(state), HORIZONTAL_ALIGNMENT_CENTER, 80, 15, color)
