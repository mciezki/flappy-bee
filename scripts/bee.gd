class_name Player
extends CharacterBody2D

@onready var jump_sfx: AudioStreamPlayer2D = $Sounds/JumpSfx
@onready var dead_sfx: AudioStreamPlayer2D = $Sounds/DeadSfx

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -450.0
const ROTATION_SPEED = 150.0 

func _physics_process(delta: float) -> void:
	if not is_on_floor() and !Main.is_first_game:
		velocity += get_gravity() * 1.5 * delta

	if Input.is_action_just_pressed("ui_accept") and Main.is_game_running and !Main.is_first_game:
		velocity.y = JUMP_VELOCITY
		sprite.rotation_degrees = -25.0
		jump_sfx.play(0)
	
	if Main.is_game_running:
		velocity.x = SPEED
	else:
		velocity.x = 0
	
	
	if velocity.y > 0:
		if sprite.rotation_degrees < 90:
			sprite.rotation_degrees += ROTATION_SPEED * delta

	if move_and_slide():
		resolve_collisions()
	
	
func resolve_collisions() -> void:
	for i in get_slide_collision_count():
		var collision := get_slide_collision(i)
		var collider := collision.get_collider()
		if collider is Pipes:
			dead_sfx.play()
			velocity.x = 0
			set_deferred('collision_mask', 0)
			Main.game_over()
			
			break


func _on_bee_visibility_notifier_screen_exited() -> void:
	var camera = $Camera2D
	
	if camera:
		var saved_pos = camera.global_position
		camera.reparent(get_parent())
		camera.global_position = saved_pos
	
	Main.game_over()
	queue_free()
