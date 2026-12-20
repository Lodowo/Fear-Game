extends Area2D

@export var damage: int = 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_to_group("player_hitbox")
