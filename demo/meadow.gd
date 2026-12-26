extends Node2D
## The town in the evening, laid out by hand with Kenney's tiles.

const Art := preload("res://demo/art.gd")
const CELL := 64.0
const PLAN := [
	"TT.TT..TTT..TT...TTT...TTT.TT..TTT",
	"T.AAAA..o...BBBB.....o....AAAA..TT",
	"..AAAA...f..BBBB...f......AAAA...T",
	"f.aaaa......bbbb.......f..aaaa..f.",
	"..aDwa..m...bdwb..s.......aDwa....",
	"PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP",
	"PPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPPP",
	"..f....g......f......g.....f......",
	"T...FFFF...o......FFFFF....o...T..",
	"TT.f......m....f.......f......TT.T",
	"TTT..T.o....TT....T..TT...T..TTTTT",
	"TTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTTT",
]


func _ready() -> void:
	var evening := CanvasModulate.new()
	evening.color = Color("#8f86c4")
	add_child(evening)
	for y in PLAN.size():
		for x in PLAN[y].length():
			if PLAN[y][x] in ["w", "D", "d"]:
				add_child(lamp((Vector2(x, y) + Vector2(0.5, 0.6)) * CELL, 110.0, 0.9))


static func lamp(at: Vector2, reach: float, energy: float) -> PointLight2D:
	var fade := Gradient.new()
	fade.set_color(0, Color.WHITE)
	fade.set_color(1, Color.BLACK)
	fade.add_point(0.4, Color(0.42, 0.42, 0.42))
	var texture := GradientTexture2D.new()
	texture.gradient = fade
	texture.fill = GradientTexture2D.FILL_RADIAL
	texture.fill_from = Vector2(0.5, 0.5)
	texture.fill_to = Vector2(1.0, 0.5)
	texture.width = 128
	texture.height = 128
	var light := PointLight2D.new()
	light.texture = texture
	light.texture_scale = reach / 64.0
	light.color = Color("#ffb04d")
	light.energy = energy
	light.position = at
	return light


func _draw() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for y in 21:
		for x in 36:
			var roll := rng.randf()
			_put(1 if roll < 0.16 else 2 if roll < 0.19 else 0, x, y)
	for y in PLAN.size():
		for x in PLAN[y].length():
			_piece(PLAN[y][x], x, y, rng.randf())


func _piece(mark: String, x: int, y: int, roll: float) -> void:
	var row: String = PLAN[y]
	var first := x == 0 or row[x - 1] != mark
	var last := x == row.length() - 1 or row[x + 1] != mark
	match mark:
		"P":
			var top: bool = PLAN[y - 1][x] != "P"
			_put(13 if top else 37, x, y)
		"A", "B":
			var roof := 52 if mark == "A" else 48
			var under: bool = PLAN[y - 1][x] == mark
			_put(roof + (12 if under else 0) + (0 if first else 2 if last else 1), x, y)
			if not under and x > 0 and row[x - 1] == mark and not last and row[x + 1] == mark and roll < 0.5:
				_put(55 if mark == "A" else 51, x, y)
		"a", "b":
			var wall := 72 if mark == "a" else 76
			_put(wall + (0 if x % 2 == 0 and first else 3 if last else 1), x, y)
		"w":
			_put(84 if _is_red(row, x) else 88, x, y)
		"D":
			_put(85, x, y)
		"d":
			_put(89, x, y)
		"T":
			_put([3, 27, 15, 16, 28, 5, 27][int(roll * 7.0)], x, y)
		"o":
			_put(5, x, y)
		"f":
			_put(2, x, y)
		"m":
			_put(29, x, y)
		"s":
			_put(83, x, y)
		"g":
			_put(17, x, y)
		"F":
			_put(80 if first else 82 if last else 81, x, y)


func _is_red(row: String, x: int) -> bool:
	return "a" in row.substr(maxi(x - 3, 0), 6) and not "b" in row.substr(maxi(x - 3, 0), 6)


func _put(index: int, x: int, y: int) -> void:
	Art.tile(self, Art.TOWN, index, (Vector2(x, y) + Vector2(0.5, 0.5)) * CELL, 4.0)
