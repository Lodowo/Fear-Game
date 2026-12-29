extends Resource

class_name PickupData
enum Effects{
	none,
	speed,
	strength,
	doublejump
}
enum CategorySpecifications{
	Currency,
	Effect,
	Item
}

@export var title: String = ""
@export var category: Array[CategorySpecifications] =[]
@export var count: int = 0
@export var value: float = 0.0
@export var effect_length: float = 0.0
@export var effect: Effects = Effects.none
