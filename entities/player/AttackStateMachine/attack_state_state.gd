extends Node
class_name BasicAttackState

@export var player: CharacterBody2D 
@export var attack_animated_sprite: AnimatedSprite2D 
@export var animation_player: AnimationPlayer

var attack_state_machine: AttackStateMachine
func enter()-> void:
	pass
func exit()-> void:
	pass
@warning_ignore("unused_parameter")
func update(delta: float)-> void:
	pass
@warning_ignore("unused_parameter")
func physics_update(delta: float)-> void:
	pass
