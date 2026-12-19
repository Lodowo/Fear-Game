extends State
class_name FallState
var has_left_ground: bool = false
func enter()-> void:
	print("Entering fall state")
	has_left_ground = true


func physics_update(delta: float)-> void:
	if player.horizontal_input != 0:
		#checks if current velocity and targeted velocity are not matching
		#if they are not matching 
		#horizonzal movement
		if player.is_turning_around and player.instant_turn_around:
			player.velocity.x = player.target_speed
		else:
			player.velocity.x = move_toward(player.velocity.x,
			 player.target_speed,
			 player.accelaration * player.floor_damping * delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.decelaration*delta)
	
	if not player.is_on_floor():
		has_left_ground = true
		player.velocity.y += player.get_custom_gravity() * delta
	
	else:
		if player.coyote_jump_available:
			if player.coyote_timer.is_stopped():
				player.coyote_timer.start()
	
	
	
	if player.jump_attempted and player.coyote_jump_available:
		state_machine.change_state("jumpstate")
	if has_left_ground and player.is_on_floor() and player.velocity.y >= 0:
		if abs(player.velocity.x)> 0.01 or player.velocity.x != 0:
			state_machine.change_state("walkstate")
		else:
			state_machine.change_state("idlestate")
