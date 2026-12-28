extends Panel

@onready var item_display: Sprite2D = $ItemDisplay

func update(item: InventoryItem):
	if !item:
		item_display.visible = true
		item_display.texture = item.texture
