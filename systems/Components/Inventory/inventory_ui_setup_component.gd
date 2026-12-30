extends Control

class_name InventoryUISetupComponent

@export var inventory: InventoryComponent
@onready var v_box_container: VBoxContainer = $VBoxContainer

func _ready() -> void:
	if not inventory:
		push_error("no inventorycomponent assigned")
		return
	inventory.inventory_changed.connect(_on_inventory_changed)
	_on_inventory_changed()



func _on_inventory_changed()-> void:
	if not inventory:
		push_error("still no inventory component assigned")
		return
	for child in v_box_container.get_children():
		child.queue_free()
	for item_id in inventory.items:
		var item_entry: Dictionary = inventory.items[item_id]
		var count: int = item_entry["count"]
		var data: PickupData = item_entry["stored_pickup_data"]
		
		var label : Label = Label.new()
		label.text = "%s x%d" % [data.title, count]
		
		v_box_container.add_child(label)
		
