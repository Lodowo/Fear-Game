extends CharacterBody2D

func _on_enemy_hurtbox_area_entered(area: Area2D) -> void:
	if area.is_in_group("player_hitbox") and "damage" in area:
		print("enemy took damage")
