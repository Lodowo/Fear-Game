extends Control


@onready var label: Label = $VBoxContainer/Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.text = "Money: " + str(EconomyManager.money)

func _process(delta: float) -> void:
	label.text = "Money: " + str(EconomyManager.money)
