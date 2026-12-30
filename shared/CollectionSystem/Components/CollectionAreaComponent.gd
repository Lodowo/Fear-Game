extends Area2D

class_name CollectionAreaComponent

@export var inventory: InventoryComponent

var inv_placeholder_has_space:bool = true

func collection_requested(pickup_data: PickupData, area: Area2D)-> bool:
	if not inventory:
		push_error("No inventory in export var")
		return false
	var worked: bool = false
	var is_currency: bool = false
	var is_effect: bool = false
	var is_item: bool = false
	for category in pickup_data.category:
		if category == PickupData.CATEGORYSPECIFICATIONS.CURRENCY:
			is_currency = true
			worked = true
		elif  category == PickupData.CATEGORYSPECIFICATIONS.EFFECT:
			is_effect = true
			worked = true
		elif category == PickupData.CATEGORYSPECIFICATIONS.ITEM: # has to be last in check so if it is not true it does not get overwritten
			is_item = true
			if inv_placeholder_has_space == true:
				worked = true
			else:
				worked = false
	
	
	if worked:
		if is_currency == true:
			if is_item == true:
				pass
			else:
				EconomyManager.money += pickup_data.value
		if is_effect == true:
			pass
		if is_item:
			inventory.item_changed(pickup_data)
		return true
	else: 
		return false
