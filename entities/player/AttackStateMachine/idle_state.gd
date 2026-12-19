extends BasicAttackState

class_name  AttackIdleState
func enter()-> void:
	animation_player.play("idleattackbasic")
	attack_animated_sprite.play("idleattackbasic")
func physics_update(delta: float)-> void:
	if player.attack_attempted == true:
		print("trying to enter attack preattackstaze")
		attack_state_machine.change_state("preattackstate")
