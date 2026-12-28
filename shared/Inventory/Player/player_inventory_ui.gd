extends Control

@onready var inventory: Inventory = preload("res://shared/Inventory/Player/PlayerInventory.tres")
@onready var slots: Array = $NinePatchRect/GridContainer.get_children()
var is_open: bool = false
func _ready() -> void:
	update_slots()
	close()

func open():
	visible = true
	is_open = true

func update_slots():
	for i in range(min(inventory.items.size(), slots.size())):
		slots[i].update(inventory.items[i])

func close():
	visible = false
	is_open = false

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Inventory"):
		if is_open:
			close()
		else:
			open()
