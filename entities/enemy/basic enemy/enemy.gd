extends CharacterBody2D

func _ready() -> void:
	$HealthComponent.died.connect(on_died)

func on_died()-> void:
	queue_free()
