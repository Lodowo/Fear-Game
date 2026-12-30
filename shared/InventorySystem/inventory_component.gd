extends Node

class_name InventoryComponent

signal inventory_changed

var items: Dictionary[ItemIDs.ItemID, Dictionary] ={}

func item_changed(pickup_data: PickupData)-> void:
	var item_id: ItemIDs.ItemID = pickup_data.ID
	
	if not item_id in items and pickup_data.count >0: #if the item does not exist and it's count is bigger than 0
		items[item_id] = {
			"count": pickup_data.count,
			"stored_pickup_data" : pickup_data
		}
		inventory_changed.emit()
	elif item_id in items: # if the item already exists
		var new_count: int = items[item_id]["count"] + pickup_data.count
		if new_count > 0: # if the new count is bigger than 0
			items[item_id]["count"] += pickup_data.count
			inventory_changed.emit()
		else: # if the item exists but it*s count is smaller than ß
			items.erase(item_id)
			inventory_changed.emit()
