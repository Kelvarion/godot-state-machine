extends Node2D
## The state machine on its own: move, dash and watch the transitions.

const Look := preload("res://demo/look.gd")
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
	help.theme = Look.make()
	help.add_theme_color_override("font_color", Color("#ffe3bd"))
	help.add_theme_color_override("font_outline_color", Color("#3f2631"))
	help.add_theme_constant_override("outline_size", 8)
	layer.add_child(help)
	_log = Label.new()
	_log.position = Vector2(24, 60)
	_log.theme = Look.make()
	_log.add_theme_font_size_override("font_size", 29)
	_log.add_theme_color_override("font_outline_color", Color("#3f2631"))
	_log.add_theme_constant_override("outline_size", 8)
	_log.add_theme_color_override("font_color", Color("#fff4de"))
	layer.add_child(_log)
	player.state_machine.state_changed.connect(_on_state_changed)


func _on_state_changed(previous: StringName, next: StringName) -> void:
	_lines.append("%s > %s" % [previous, next])
	if _lines.size() > 8:
		_lines.remove_at(0)
	_log.text = "\n".join(_lines)
