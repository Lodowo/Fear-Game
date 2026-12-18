extends State

class_name WalkState
func enter()-> void:
	print("Entered Walk state")
func physics_update(delta: float)-> void:
	if player.horizontal_input != 0:
		#checks if current velocity and targeted velocity are not matching
		#if they are not matching 
		if player.is_turning_around and player.instant_turn_around:
			player.velocity.x = player.target_speed
		else:
			player.velocity.x = move_toward(player.velocity.x,
			 player.target_speed,
			 player.accelaration *player.floor_damping* delta)
	else:
		player.velocity.x = move_toward(player.velocity.x, 0, player.decelaration*delta)
	
	if player.jump_attempted :
		state_machine.change_state("jumpstate")
		
		
	elif not player.is_on_floor():
		state_machine.change_state("fallstate")
		player.coyote_timer.start()
		
		
	if player.velocity.x == 0:
			state_machine.change_state("idlestate")
