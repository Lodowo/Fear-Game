extends Control

var is_open: bool = false
func _ready() -> void:
	close()

func open():
	visible = true
	is_open = true

func close():
	visible = false
	is_open = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Inventory"):
		if is_open:
			close()
		else:
			open()
