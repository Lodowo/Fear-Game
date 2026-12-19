extends Node
class_name State

@onready var player: CharacterBody2D = $"../.."
@export var player_animated_sprite_2d: AnimatedSprite2D
@export var animation_player: AnimationPlayer 



var state_machine: StateMachine
func enter()-> void:
	pass
func exit()-> void:
	pass
func update(delta: float)-> void:
	pass
func physics_update(delta: float)-> void:
	pass
