extends CharacterBody2D
@export var speed: float = 400
@export var accelaration: float = 8500
@export var decelaration: float = 6000
@export var gravity: float = 1000
@export var fall_gravity: float = 2000
@export var jump_velocity: float = -1000
@export var animation_player: AnimationPlayer
@export var attack_animated_sprite: AnimatedSprite2D
@export var player_animated_spre: AnimatedSprite2D
@export var pivot: Node2D


@export  var health: int = 3

var attack_attempted: bool
@export var attack_buffer_patience: float = 0.1 
var attack_timer: Timer
var input_buffer: Timer
@export var input_buffer_patience: float = 0.1

@export var coyote_timer_patience = 0.08
var coyote_timer: Timer
var coyote_jump_available: bool

var horizontal_movable: bool = true
var instant_turn_around: bool = true
var horizontal_input: float
var is_turning_around: bool = true
var target_speed: float = 0
var floor_damping: float
var jump_attempted: bool
var looking_left: bool
func _ready() -> void:
	add_to_group("Player") #used for collision in RoomChangeGlobal
	#setup input buffer timer
	input_buffer = Timer.new()
	input_buffer.wait_time = input_buffer_patience
	input_buffer.one_shot = true
	input_buffer.timeout.connect(input_timeout)
	add_child(input_buffer)
		#setup coyote timer
	coyote_timer = Timer.new()
	coyote_timer.wait_time = coyote_timer_patience
	coyote_timer.one_shot = true
	add_child(coyote_timer)
	coyote_timer.timeout.connect(coyote_timeout)
	
	attack_timer = Timer.new()
	attack_timer.wait_time = attack_buffer_patience
	attack_timer.one_shot = true
	add_child(attack_timer)
	attack_timer.timeout.connect(attack_timeout)
	#RoomChangeCode
	if RoomChangeGlobal.activate:
		global_position = RoomChangeGlobal.player_pos
		if RoomChangeGlobal.player_jump_on_enter:
			velocity.y = jump_velocity
		RoomChangeGlobal.activate = false

func coyote_timeout()-> void:
	coyote_jump_available = false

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
func get_custom_gravity()-> float:
	return gravity if velocity.y < 0 else fall_gravity

func input_timeout()-> void:
	jump_attempted = false

func attack_timeout()-> void:
	attack_attempted = false


func _on_hurt_box_area_entered(area: Area2D) -> void:
	if area.is_in_group("damage_zone"):
		health -= area.damage
		print("player took dmg, health is now: "+ str(health))  
