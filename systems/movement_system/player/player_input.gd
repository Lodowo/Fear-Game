extends Node

class_name PlayerInput

@export var input_buffer: InputBufferComponent

func _physics_process(_delta: float) -> void:
	#input detection
	if Input.is_action_just_pressed("attack"):
		attack_attempted = true
		attack_timer.start()
	else:
		attack_attempted = false
	horizontal_input= Input.get_axis("move_left","move_right")
	if horizontal_input > 0:
		looking_left = false
	elif horizontal_input < 0:
		looking_left = true
	
	if Input.is_action_just_pressed("jump"):
		jump_attempted = true
		input_buffer.start()
	target_speed = horizontal_input *speed
	
	floor_damping = 1.0 if is_on_floor() else 0.6
	if is_on_floor():
		coyote_jump_available = true
		coyote_timer.stop()
	

	#horizontal movement
	if horizontal_input != 0:
		is_turning_around= velocity.x != 0 and signf(horizontal_input) != signf(velocity.x)
	move_and_slide()
