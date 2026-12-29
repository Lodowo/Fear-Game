class_name HealthComponent
extends Node

signal died 
signal health_changed(new_amount)
@export var max_health: float = 10
var current_health: float

func _ready() -> void:
	current_health = max_health

func damage(attack: int):
	current_health -= attack
	health_changed.emit(current_health)
	print("func damage works")
	
	if current_health <= 0:
		died.emit()
