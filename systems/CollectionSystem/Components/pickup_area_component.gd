extends Area2D

class_name PickupArea

@export var pickup_data: PickupData
@export var delete_after_collection: bool = true
@export var protection_time: float = 0.0
var collected: bool = false


func _ready() -> void:
	area_entered.connect(on_area_entered)

func on_area_entered(area: Area2D)-> void:
	if pickup_data == null:
		print("pickupdata not defined")
		return
	var accepted: bool = false
	if area is not CollectionAreaComponent:
		print("false type")
		return
	if !collected:
		if area.has_method("collection_requested"):
			accepted = area.collection_requested(pickup_data)
		if accepted:
			collected = true
			if delete_after_collection:
				print("gets_deleteted")
				get_parent().queue_free()
