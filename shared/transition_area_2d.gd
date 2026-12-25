extends Area2D
@export var connected_room: String
@export var player_pos: Vector2
@export var player_jump_on_enter: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("Player"):
		RoomChangeGlobal.activate = true
		RoomChangeGlobal.player_pos = player_pos
		RoomChangeGlobal.player_jump_on_enter = player_jump_on_enter
		get_tree().call_deferred("change_scene_to_file", connected_room)
