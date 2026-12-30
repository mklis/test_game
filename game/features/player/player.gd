extends CharacterBody2D

@export_range(50, 600, 5) var speed: float = 220.0
@export_range(1.0, 3.0, 0.05) var sprint_speed_multiplier: float = 1.6

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	direction.x += int(Input.is_physical_key_pressed(KEY_D)) - int(Input.is_physical_key_pressed(KEY_A))
	direction.y += int(Input.is_physical_key_pressed(KEY_S)) - int(Input.is_physical_key_pressed(KEY_W))
	velocity = direction.limit_length() * speed
	if Input.is_key_pressed(KEY_SHIFT):
		velocity *= sprint_speed_multiplier
	move_and_slide()

func _draw() -> void:
	draw_circle(Vector2(0, 9), 16, Color("17393788"))
	draw_circle(Vector2.ZERO, 17, Color("153237"))
	draw_circle(Vector2.ZERO, 14, Color("fff7db"))
	for x in [-5, 5]:
		draw_circle(Vector2(x, -2), 2.5, Color("153237"))
	draw_line(Vector2(-11, 9), Vector2(11, 9), Color("ff715b"), 5)
	draw_line(Vector2(-9, 9), Vector2(-19, 15), Color("ff715b"), 5)
