extends Node2D

const STARS := [Vector2(105, 130), Vector2(480, 300), Vector2(845, 455)]
const WALLS := [
	Rect2(0, 0, 960, 82), Rect2(0, 518, 960, 22),
	Rect2(0, 82, 22, 436), Rect2(938, 82, 22, 436),
	Rect2(180, 82, 64, 148), Rect2(180, 370, 190, 64),
	Rect2(330, 180, 260, 62), Rect2(440, 350, 64, 168),
	Rect2(680, 150, 150, 64), Rect2(610, 300, 180, 64),
	Rect2(726, 364, 64, 70)
]

var remaining: Array[Vector2] = []
var elapsed_seconds := 0.0
var clock := Label.new()
@onready var player: CharacterBody2D = $Player
@onready var minotaur := $Minotaur
var game_over := false

func _ready() -> void:
	remaining.assign(STARS)
	clock.position = Vector2(665, 17)
	clock.add_theme_font_size_override("font_size", 20)
	clock.text = _time_text()
	add_child(clock)
	var terrain := StaticBody2D.new()
	add_child(terrain)
	for wall: Rect2 in WALLS:
		var collider := CollisionShape2D.new()
		var shape := RectangleShape2D.new()
		shape.size = wall.size
		collider.shape = shape
		collider.position = wall.get_center()
		terrain.add_child(collider)

func _time_text() -> String:
	var ticks := roundi(elapsed_seconds * 100)
	return "%02d:%02d.%02d" % [floori(ticks / 6000.0), floori(ticks / 100.0) % 60, ticks % 100]

func _physics_process(delta: float) -> void:
	elapsed_seconds += delta
	clock.text = _time_text()
	minotaur.advance(delta)
	# Player radius 15 plus the minotaur's 20-pixel body.
	if player.position.distance_squared_to(minotaur.position) <= 35 * 35:
		game_over = true
		_finish()
		return
	for star in remaining:
		if player.position.distance_squared_to(star) <= 30 * 30:
			remaining.erase(star)
			if remaining.is_empty():
				_finish()
			queue_redraw()
			break

func _finish() -> void:
	set_physics_process(false)
	player.set_physics_process(false)
	player.hide()
	minotaur.hide()
	queue_redraw()

func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_pressed() and not event.is_echo() and event.physical_keycode == KEY_R:
		get_tree().reload_current_scene()

func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 540), Color("62ae82"))
	var rng := RandomNumberGenerator.new()
	rng.seed = 27
	for i in 310:
		var p := Vector2(rng.randi_range(20, 935), rng.randi_range(80, 515))
		draw_line(p, p + Vector2(3, -5), Color("488f70"), 2)
		draw_line(p, p + Vector2(-2, -4), Color("488f70"), 2)
		if i % 9 == 0:
			draw_circle(p + Vector2(2, -6), 3, Color("ffe6bc"))
	for wall: Rect2 in WALLS:
		draw_rect(wall, Color("183f40"))
		draw_rect(wall.grow(-3).grow_side(SIDE_BOTTOM, -6), Color("256451"))
		draw_line(wall.position + Vector2(3, 4), Vector2(wall.end.x - 3, wall.position.y + 4), Color("86cf84"), 4)
		for x in range(int(wall.position.x) + 10, int(wall.end.x) - 5, 18):
			draw_circle(Vector2(x, wall.position.y + 11), 4, Color("398261"))
	for star in remaining:
		_draw_star(star)
	draw_rect(Rect2(0, 0, 960, 64), Color("132e34"))
	_text("STAR GARDEN", 28, 41, 23)
	_text("WASD / Arrows   Move      Shift   Sprint      R   Restart", 225, 39, 16)
	_draw_star(Vector2(839, 32))
	_text("%d / %d" % [STARS.size() - remaining.size(), STARS.size()], 870, 41, 23)
	if game_over or remaining.is_empty():
		draw_rect(Rect2(0, 64, 960, 476), Color("102b35ad"))
		draw_rect(Rect2(285, 206, 390, 176), Color("132e34"))
		if game_over:
			_text("Game over", 285, 263, 32, 390)
			_text("The minotaur caught you!", 285, 308, 21, 390)
		else:
			_celebrate()
			_text("All stars collected!", 285, 263, 32, 390)
			_text("Time   " + _time_text(), 285, 308, 24, 390)
		_text("Press R to play again", 285, 351, 18, 390)
	draw_rect(Rect2(874, 518, 86, 22), Color("132e34"))
	_text("v" + str(ProjectSettings.get_setting("application/config/version")), 874, 534, 14, 86)

func _celebrate() -> void:
	var colors := [Color("ffda49"), Color("ff886b"), Color("83f7d8"), Color("fff7db")]
	for i in 64:
		var ray := Vector2.RIGHT.rotated(i * TAU / 64)
		var point := Vector2(480, 294) + ray * Vector2(280, 146) * (1.0 + (i % 5) * 0.1)
		draw_line(point, point + ray.rotated(i) * 10, colors[i % 4], 4, true)
	for i in [-1, 0, 1]:
		_draw_star(Vector2(480 + i * 54, 185 + abs(i) * 15))

func _text(value: String, x: int, y: int, size: int, width := -1) -> void:
	var align := HORIZONTAL_ALIGNMENT_CENTER if width > 0 else HORIZONTAL_ALIGNMENT_LEFT
	draw_string(ThemeDB.fallback_font, Vector2(x, y), value, align, width, size, Color("fff7db"))

func _draw_star(center: Vector2) -> void:
	draw_circle(center, 23, Color("ffdd5933"))
	var points := PackedVector2Array()
	for i in 10:
		points.append(center + Vector2.UP.rotated(i * PI / 5) * (18 if i % 2 == 0 else 9))
	draw_colored_polygon(points, Color("ffda49"))
	points.append(points[0])
	draw_polyline(points, Color("fff3ae"), 2, true)
