extends Node


class_name InputBufferComponent

@export var coyote_timer_patience: float = 0.08
var coyote_timer: Timer
var coyote_jump_available: bool = false

@export var jump_buffer_patience: float = 0.1
var jump_buffer: Timer
var jump_attempted: bool

var horizontal_input

func _ready() -> void:
		#setup jump buffer timer
	jump_buffer = Timer.new()
	jump_buffer.wait_time = jump_buffer_patience
	jump_buffer.one_shot = true
	jump_buffer.timeout.connect(jump_timeout)
	add_child(jump_buffer)
		#setup coyote timer
	coyote_timer = Timer.new()
	coyote_timer.wait_time = coyote_timer_patience
	coyote_timer.one_shot = true
	add_child(coyote_timer)
	coyote_timer.timeout.connect(coyote_timeout)
	

func coyote_timeout()-> void:
	coyote_jump_available = false

func jump_timeout()-> void:
	jump_attempted = false
