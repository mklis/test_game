extends SceneTree

var failed := false

func _initialize() -> void:
	_run.call_deferred()

func _check(condition: bool, message: String) -> void:
	if not condition:
		push_error(message)
		failed = true

func _key(code: Key, down: bool) -> void:
	var event := InputEventKey.new()
	event.keycode = code
	event.physical_keycode = code
	event.pressed = down
	Input.parse_input_event(event)
	Input.flush_buffered_events()

func _walk(code: Key, frames: int) -> void:
	_key(code, true)
	for i in frames:
		await physics_frame
	_key(code, false)
	await physics_frame

func _run() -> void:
	if change_scene_to_file("res://main/main.tscn") != OK:
		push_error("Cannot load Main")
		quit(1)
		return
	await scene_changed
	await physics_frame
	var player: CharacterBody2D = current_scene.player
	_check(current_scene.remaining.size() == 3, "Initial count")
	await _capture("start")
	await _walk(KEY_W, 46)
	_check(current_scene.remaining.size() == 2, "First star")
	await _walk(KEY_RIGHT, 40)
	_check(absf(player.position.x - 165) < 1, "Hedge collision")
	await _walk(KEY_A, 17)
	await _walk(KEY_DOWN, 46)
	await _walk(KEY_D, 103)
	_check(current_scene.remaining.size() == 1, "Second star")
	# Cross the narrow passage above the right hedge at y = 270.
	await _walk(KEY_UP, 7)
	await _walk(KEY_D, 99)
	await _walk(KEY_S, 55)
	_check(current_scene.remaining.is_empty() and not player.is_physics_processing(), "Victory")
	await _capture("win")
	_key(KEY_R, true)
	_key(KEY_R, false)
	for i in 4:
		await process_frame
	_check(current_scene != null and current_scene.remaining.size() == 3 and current_scene.player.position == Vector2(100, 296), "Restart")
	await _walk(KEY_LEFT, 35)
	_check(absf(current_scene.player.position.x - 37) < 1, "Outer wall")
	print("Prototype checks: ", "FAILED" if failed else "PASS")
	quit(1 if failed else 0)

func _capture(label: String) -> void:
	if "--screenshots" in OS.get_cmdline_user_args():
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://.godot/" + label + ".png")
