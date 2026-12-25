extends  Node
@export var start_room: PackedScene
@onready var room_container: Node2D = $RoomContainer
@onready var ui: CanvasLayer = $UI

func _ready() -> void:
	RoomChangeGlobal.room_change_requested.connect(_on_room_cange_requested)
	_load_room(start_room)

func _on_room_cange_requested(room_path: PackedScene, target_pos: Vector2, jump_on_enter: bool)-> void:
	var new_room := _load_room(room_path)
	if new_room == null:
		print("new room is null")
		return 
	await get_tree().process_frame
	
	var player:= get_tree().get_first_node_in_group("Player")
	if player:
		player.global_position = target_pos#
		if jump_on_enter:
			player.velocity.y = player.jump_velocity


func _load_room(room_path: PackedScene)-> Node:
	if room_path == null:
		print("room path is empty")
		return null
	for child in room_container.get_children():
		room_container.remove_child(child)
		child.queue_free()
	var room_instance= room_path.instantiate()
	room_container.add_child(room_instance)
	return room_instance
