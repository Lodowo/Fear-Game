extends Area2D
@export var connected_room: PackedScene
@export var player_pos: Vector2
@export var player_jump_on_enter: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		RoomChangeGlobal.request_room_change.call_deferred(connected_room, player_pos, player_jump_on_enter)
		
