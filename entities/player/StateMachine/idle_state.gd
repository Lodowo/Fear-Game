extends State
class_name IdleState

func enter():
	print ("Entering Idle State")

func physics_update(delta: float)-> void:
	if player.horizontal_input !=0:
		state_machine.change_state("walkstate")
	elif player.jump_attempted:
		state_machine.change_state("jumpstate")
	elif not player.is_on_floor():
		state_machine.change_state("fallstate")
