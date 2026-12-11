extends Node2D
## Night-time backdrop for the demos, drawn from a fixed seed.

const SIZE := Vector2(2200.0, 1300.0)


func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, SIZE), Color("#142238"))
	var rng := RandomNumberGenerator.new()
	rng.seed = 11
	for i in 140:
		var at := Vector2(rng.randf_range(0, SIZE.x), rng.randf_range(0, SIZE.y))
		draw_circle(at, rng.randf_range(14, 46), Color("#19304a", rng.randf_range(0.25, 0.7)))
	draw_polyline(PackedVector2Array([Vector2(-20, 520), Vector2(220, 440), Vector2(470, 430), Vector2(700, 500), Vector2(930, 470), Vector2(1300, 360), Vector2(2200, 380)]), Color("#2b3350"), 54.0, true)
	for i in 420:
		var base := Vector2(rng.randf_range(0, SIZE.x), rng.randf_range(90, SIZE.y))
		var tint := Color("#2f6f5e").lerp(Color("#4aa37b"), rng.randf())
		for blade: float in [-5.0, 0.0, 5.0]:
			draw_line(base, base + Vector2(blade, -rng.randf_range(7, 15)), tint, 2.0)
