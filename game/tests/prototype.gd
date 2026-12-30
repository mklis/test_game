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

func _walk(code: Key, distance: float) -> void:
	var frames := roundi(distance * Engine.physics_ticks_per_second / current_scene.player.speed)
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
	_check(not str(ProjectSettings.get_setting("application/config/version", "")).is_empty(), "Project version")
	await _capture("start")
	await _walk(KEY_W, 166)
	_check(current_scene.remaining.size() == 2, "First star")
	await _walk(KEY_RIGHT, 140)
	_check(absf(player.position.x - 165) < 1, "Hedge collision")
	await _walk(KEY_A, 65)
	await _walk(KEY_DOWN, 166)
	await _walk(KEY_D, 380)
	_check(current_scene.remaining.size() == 1, "Second star")
	# Cross the narrow passage above the right hedge at y = 270.
	await _walk(KEY_UP, 26)
	await _walk(KEY_D, 365)
	await _walk(KEY_S, 185)
	_check(current_scene.remaining.is_empty() and not player.is_physics_processing(), "Victory")
	var finish: float = current_scene.elapsed_seconds
	for i in 12:
		await physics_frame
	_check(finish > 0 and current_scene.elapsed_seconds == finish, "Timer stops at victory")
	await _capture("win")
	_key(KEY_R, true)
	_key(KEY_R, false)
	for i in 4:
		await process_frame
	_check(current_scene != null and current_scene.remaining.size() == 3 and current_scene.player.position == Vector2(100, 296), "Restart")
	_check(current_scene.elapsed_seconds < 0.2, "Timer reset")
	player = current_scene.player
	_key(KEY_SHIFT, true)
	_key(KEY_D, true)
	for i in 4:
		await physics_frame
	_check(is_equal_approx(player.velocity.x, player.speed * player.sprint_speed_multiplier), "Sprint")
	_key(KEY_SHIFT, false)
	await physics_frame
	_check(is_equal_approx(player.velocity.x, player.speed), "Release Shift")
	_key(KEY_D, false)
	await _walk(KEY_LEFT, 240)
	_check(absf(current_scene.player.position.x - 37) < 1, "Outer wall")
	# Wait in the vertical patrol lane for the minotaur to reach us.
	await _walk(KEY_D, 518)
	_check(not current_scene.game_over, "Safe before contact")
	for i in 420:
		await physics_frame
		if current_scene.game_over:
			break
	_check(current_scene.game_over and not player.is_physics_processing(), "Minotaur contact")
	var loss_time: float = current_scene.elapsed_seconds
	await _walk(KEY_A, 40)
	_check(loss_time == current_scene.elapsed_seconds, "Timer stops on loss")
	await _capture("loss")
	_key(KEY_R, true)
	_key(KEY_R, false)
	for i in 4:
		await process_frame
	_check(not current_scene.game_over and current_scene.player.is_physics_processing()
		and current_scene.remaining.size() == 3 and current_scene.elapsed_seconds < 0.2, "Restart after loss")
	print("Prototype checks: ", "FAILED" if failed else "PASS")
	quit(1 if failed else 0)

func _capture(label: String) -> void:
	if "--screenshots" in OS.get_cmdline_user_args():
		await RenderingServer.frame_post_draw
		root.get_texture().get_image().save_png("res://.godot/" + label + ".png")
