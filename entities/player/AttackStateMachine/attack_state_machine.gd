extends Node
class_name AttackStateMachine
@export var initial_state:  BasicAttackState
var current_state:  BasicAttackState
var states: Dictionary =  {}
func _ready() -> void:
	#Register all child states
	for child in get_children():
		if child is BasicAttackState:
			print(child)
			states[child.name.to_lower()] = child
			child.attack_state_machine = self
	if initial_state:
		change_state(initial_state.name.to_lower())
func _process(delta: float) -> void:
	if current_state:
		current_state.update(delta)
func _physics_process(delta: float) -> void:
	if current_state:
		current_state.physics_update(delta)
func change_state(new_state_name: String)-> void:
	if current_state:
		current_state.exit()
	
	
	current_state = states.get(new_state_name.to_lower())
	
	if current_state:
		current_state.enter()
