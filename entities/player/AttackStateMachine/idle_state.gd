extends BasicAttackState

class_name  AttackIdleState
func enter()-> void:
	animation_player.play("idleattackbasic")
	attack_animated_sprite.play("idleattackbasic")
@warning_ignore("unused_parameter")
func physics_update(delta: float)-> void:
	if player.looking_left == true:
		player.pivot.scale.x = -1
	
	else:
		player.pivot.scale.x = 1
	if player.attack_attempted == true:
		attack_state_machine.change_state("preattackstate")
