extends Node2D

const ROUTE := [Vector2(555, 270), Vector2(120, 270), Vector2(555, 270), Vector2(555, 470)]
const SPEED := 32.0
var waypoint := 0

func advance(delta: float) -> void:
	position = position.move_toward(ROUTE[waypoint], SPEED * delta)
	if position == ROUTE[waypoint]:
		waypoint = (waypoint + 1) % ROUTE.size()

func _draw() -> void:
	var ink := Color("361f32")
	var bronze := Color("bb5638")
	var ivory := Color("ffedc5")
	draw_circle(Vector2(0, 7), 21, Color("17393777"))
	for side in [-1, 1]:
		draw_circle(Vector2(side * 8, 15), 6, ink)
		draw_circle(Vector2(side * 16, 5), 9, ink)
		draw_circle(Vector2(side * 16, 4), 6, bronze)
		var horn := PackedVector2Array([Vector2(side * 10, -5), Vector2(side * 21, -10),
			Vector2(side * 24, -25), Vector2(side * 15, -16), Vector2(side * 7, -16)])
		draw_colored_polygon(horn, ivory)
		draw_polyline(horn, ink, 2, true)
	draw_circle(Vector2(0, -3), 17, ink)
	draw_circle(Vector2(0, -3), 14, bronze)
	draw_rect(Rect2(-11, 1, 22, 12), Color("ed9671"))
	for side in [-1, 1]:
		draw_line(Vector2(side * 10, -8), Vector2(side * 3, -5), ink, 6)
		draw_circle(Vector2(side * 6, -5), 2, Color("ffe265"))
		draw_circle(Vector2(side * 5, 6), 2, ink)
	draw_arc(Vector2(0, 10), 4, 0, PI, 12, Color("ffda49"), 2)
