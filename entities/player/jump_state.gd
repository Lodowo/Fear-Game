extends State

class_name JumpState
var has_left_ground: bool
func enter()-> void:
	print("Enterehunasg jkladfuha state") 
	has_left_ground = true
	if player.is_on_floor() or player.coyote_jump_available:
		player.velocity.y = player.jump_velocity
		player.coyote_jump_available = false
		player.coyote_timer.stop()
		if player.input_buffer:
			player.input_buffer.stop()
		
func physics_update(delta: float)-> void:
	if player.horizontal_input != 0:
		#checks if current velocity and targeted velocity are not matching
		#if they are not matching 
		if player.is_turning_around and player.instant_turn_around:
			player.velocity.x = player.target_speed
		else:
			player.velocity.x = move_toward(player.velocity.x,
			 player.target_speed,
			 player.accelaration * player.floor_damping * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.decelaration*delta)
	

	if Input.is_action_just_released("jump") and player.velocity.y < 0:
		player.velocity.y = player.jump_velocity / 4
	
	if not player.is_on_floor():
		has_left_ground = true
	player.velocity.y += player.get_custom_gravity() * delta
	if player.is_on_floor():
		player.coyote_jump_available = true
		player.coyote_timer.stop()
	else:
		if player.coyote_jump_available:
			if player.coyote_timer.is_stopped():
				player.coyote_timer.start()
		
		
	
	
	if has_left_ground and player.is_on_floor() and player.velocity.y >= 0:
		if abs(player.velocity.x)> 0.01 or player.velocity.x != 0:
			state_machine.change_state("walkstate")
		else:
			state_machine.change_state("idlestate")
