extends Label

@onready var health_component: HealthComponent = $"../HealthComponent"

# Called when the node enters the scene tree for the first time.
func _physics_process(delta: float) -> void:
	text = "Health: \n" + str(health_component.current_health)
