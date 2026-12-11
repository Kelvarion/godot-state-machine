extends Node2D
## The state machine on its own: move, dash and watch the transitions.

const Player := preload("res://demo/player.gd")

var _log: Label
var _lines: PackedStringArray = []

@onready var player: Player = $Player


func _ready() -> void:
	var layer := CanvasLayer.new()
	add_child(layer)
	var help := Label.new()
	help.text = "Move: WASD / arrows    Dash: Shift or Space"
	help.position = Vector2(24, 18)
	layer.add_child(help)
	_log = Label.new()
	_log.position = Vector2(24, 52)
	_log.add_theme_color_override("font_color", Color("#c9d3f5"))
	layer.add_child(_log)
	player.state_machine.state_changed.connect(_on_state_changed)


func _on_state_changed(previous: StringName, next: StringName) -> void:
	_lines.append("%s  >  %s" % [previous, next])
	if _lines.size() > 8:
		_lines.remove_at(0)
	_log.text = "\n".join(_lines)
