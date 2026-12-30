class_name HitboxComponent
extends Area2D

@export var attack_damage: float = 10.0

func _init() -> void:
	area_entered.connect(_on_area_entered)


func _on_area_entered(area: Area2D):
	if area is HurtboxComponent:
		area.take_hit(attack_damage)
