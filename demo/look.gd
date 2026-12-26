extends RefCounted
## A Godot Theme made from Kenney's RPG interface pack (kenney.nl, CC0). Swap it for your own.

const FONT := preload("res://demo/art/jersey15.ttf")
const INK := Color("#3f2631")
const PAPER := Color("#fff4de")


static func box(texture: String, inside := 12.0, edge := 12.0) -> StyleBoxTexture:
	var style := StyleBoxTexture.new()
	style.texture = load("res://demo/art/%s.png" % texture)
	style.set_texture_margin_all(edge)
	style.set_content_margin_all(inside)
	return style


static func make(panel := "panel_beigeLight", button := "beige", ink := Color("#3f2631"), button_ink := Color("#3f2631")) -> Theme:
	var theme := Theme.new()
	theme.default_font = FONT
	theme.default_font_size = 24
	theme.set_stylebox("panel", "PanelContainer", box(panel, 14.0))
	theme.set_stylebox("panel", "Panel", box(panel, 14.0))
	theme.set_color("font_color", "Label", ink)
	theme.set_color("default_color", "RichTextLabel", ink)
	for part: String in ["normal", "bold", "italics", "bold_italics", "mono"]:
		theme.set_font_size(part + "_font_size", "RichTextLabel", 24)
	var tab_on := box("buttonLong_brown", 10.0)
	for kind: String in ["TabContainer", "TabBar"]:
		theme.set_stylebox("tab_selected", kind, tab_on)
		theme.set_stylebox("tab_focus", kind, StyleBoxEmpty.new())
		for state: String in ["tab_unselected", "tab_hovered", "tab_disabled"]:
			theme.set_stylebox(state, kind, box("buttonLong_beige", 10.0))
		theme.set_color("font_selected_color", kind, PAPER)
		theme.set_color("font_unselected_color", kind, INK)
		theme.set_color("font_hovered_color", kind, INK)
	theme.set_stylebox("panel", "TabContainer", StyleBoxEmpty.new())
	for entry: Array in [["background", "#cdb98f"], ["fill", "#3e8948"]]:
		var bar := StyleBoxFlat.new()
		bar.bg_color = Color(entry[1])
		bar.set_content_margin_all(5)
		theme.set_stylebox(entry[0], "ProgressBar", bar)
	theme.set_stylebox("normal", "Button", box("buttonLong_" + button, 10.0))
	theme.set_stylebox("hover", "Button", box("buttonLong_" + button, 10.0))
	theme.set_stylebox("focus", "Button", StyleBoxEmpty.new())
	var pressed := box("buttonLong_" + button + "_pressed", 10.0)
	theme.set_stylebox("pressed", "Button", pressed)
	theme.set_stylebox("hover_pressed", "Button", pressed)
	var off := box("buttonLong_" + button, 10.0)
	off.modulate_color = Color(1, 1, 1, 0.45)
	theme.set_stylebox("disabled", "Button", off)
	for state: String in ["font_color", "font_hover_color", "font_pressed_color", "font_focus_color", "font_hover_pressed_color"]:
		theme.set_color(state, "Button", button_ink)
	theme.set_color("font_disabled_color", "Button", Color(button_ink, 0.55))
	return theme
