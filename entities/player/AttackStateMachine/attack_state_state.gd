extends Node
class_name BasicAttackState

@onready var player: CharacterBody2D = $"../.."
@onready var attack_animated_sprite: AnimatedSprite2D = $"../../AttackAnimatedSprite2D"
@onready var animation_player: AnimationPlayer = $"../../AnimationPlayer"

var attack_state_machine: AttackStateMachine
func enter()-> void:
	pass
func exit()-> void:
	pass
func update(delta: float)-> void:
	pass
func physics_update(delta: float)-> void:
	pass
