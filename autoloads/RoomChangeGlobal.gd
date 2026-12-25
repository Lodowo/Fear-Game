extends Node
signal room_change_requested(room_path: PackedScene, target_pos: Vector2, jump_on_enter: bool)
var player_pos: Vector2
var active: bool = false
var player_jump_on_enter: bool = false

func request_room_change(room_path: PackedScene, target_pos: Vector2, jump_on_enter: bool)-> void:
	active = true
	player_pos = target_pos
	player_jump_on_enter = jump_on_enter
	room_change_requested.emit(room_path, target_pos, jump_on_enter)	
