extends BasicAttackState

class_name PreAttackState

func enter()-> void:
	attack_animated_sprite.play("preattackbasic")
	animation_player.play("preattackbasic")
	print("Entering pre attack state")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	print("finished"+anim_name+"animation")
	if anim_name == "preattackbasic":
		attack_state_machine.change_state("attackstate")
