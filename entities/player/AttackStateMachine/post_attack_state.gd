extends BasicAttackState

class_name PostAttackState
func enter()-> void:
	attack_animated_sprite.play("postattackbasic")
	animation_player.play("postattackbasic")

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	print("finished"+anim_name+"animation")
	if anim_name == "postattackbasic":
		attack_state_machine.change_state("idlestate")
