extends Area2D

class_name CollectionAreaComponent

var inv_placeholder_has_space:bool = true

func collection_requested(pickup_data: PickupData)-> bool:
	var worked: bool = false
	var is_currency: bool = false
	var is_effect: bool = false
	var is_item: bool = false
	for category in pickup_data.category:
		if category == PickupData.CategorySpecifications.Currency:
			is_currency = true
			worked = true
		elif  category == PickupData.CategorySpecifications.Effect:
			is_effect = true
			worked = true
		elif category == PickupData.CategorySpecifications.Item: # has to be last in check so if it is not true it does not get overwritten
			is_item = true
			if inv_placeholder_has_space == true:
				worked = true
			else:
				worked = false
	
	
	if worked:
		if is_currency == true:
			EconomyManager.money += pickup_data.value
			print(EconomyManager.money)
		if is_effect == true:
			pass
		if is_item:
			pass
		return true
	else: 
		return false
