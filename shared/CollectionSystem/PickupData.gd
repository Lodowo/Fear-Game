extends Resource

class_name PickupData
enum Effects{
	NONE,
	SPEED,
	STRENGTH,
	DOUBLEJUMP
}
enum CATEGORYSPECIFICATIONS{
	CURRENCY,
	EFFECT,
	ITEM
}

@export var title: String = ""
@export var ID: ItemIDs.ItemID 
@export var category: Array[CATEGORYSPECIFICATIONS] =[]
@export var count: int = 0
@export var value: float = 0.0
@export var effect_length: float = 0.0
@export var effect: Effects = Effects.NONE
