extends CharacterBody2D
@export var speed: float = 400
@export var accelaration: float = 8500
@export var decelaration: float = 6000
@export var gravity: float = 1000
@export var fall_gravity: float = 2000
@export var jump_velocity: float = -1000
var input_buffer: Timer
@export var input_buffer_patience = 0.1
@export var coyote_timer_patience = 0.08
var coyote_timer: Timer
var coyote_jump_available: bool
var moving_left: bool = false
var moving_right: bool = false
var instant_turn_around: bool = true
func _ready() -> void:
	#setup input buffer timer
	input_buffer = Timer.new()
	input_buffer.wait_time = input_buffer_patience
	input_buffer.one_shot = true
	add_child(input_buffer)
		#setup coyote timer
	coyote_timer = Timer.new()
	coyote_timer.wait_time = coyote_timer_patience
	coyote_timer.one_shot = true
	add_child(coyote_timer)
	coyote_timer.timeout.connect(coyote_timeout)
func coyote_timeout()-> void:
	coyote_jump_available = false

func _physics_process(delta: float) -> void:
	#input detection
	var horizontal_input: float = Input.get_axis("move_left","move_right")
	var jump_attempted = Input.is_action_just_pressed("jump")
	var target_speed: float = horizontal_input *speed
	
	if jump_attempted or input_buffer.time_left > 0:
		if coyote_jump_available:
			velocity.y = jump_velocity
			coyote_jump_available = false
		elif jump_attempted:
			input_buffer.start()
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity.y = jump_velocity / 4
	
	if is_on_floor():
		coyote_jump_available = true
		coyote_timer.stop()
	else:
		if coyote_jump_available:
			if coyote_timer.is_stopped():
				coyote_timer.start()
		velocity.y += get_custom_gravity() * delta
		
		var floor_damping: float = 1.0 if is_on_floor() else 0.2
	#horizontal movement
	if horizontal_input != 0:
		#checks if current velocity and targeted velocity are not matching
		var is_turning_around: bool = velocity.x != 0 and signf(horizontal_input) != signf(velocity.x)
		#if they are not matching 
		if is_turning_around and instant_turn_around:
			velocity.x = target_speed
		else:
			velocity.x = move_toward(velocity.x, target_speed, accelaration * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, decelaration*delta)
	move_and_slide()
func get_custom_gravity()-> float:
	return gravity if velocity.y < 0 else fall_gravity
