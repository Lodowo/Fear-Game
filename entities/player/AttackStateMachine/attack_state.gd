extends BasicAttackState

class_name AttackState

func enter()-> void:
	attack_animated_sprite.play("attackbasic")
	animation_player.play("attackbasic")


func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	print("finished"+anim_name+"animation")
	if anim_name == "attackbasic":
		attack_state_machine.change_state("postattackstate")
