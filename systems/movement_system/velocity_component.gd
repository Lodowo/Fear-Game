extends Node


class_name VelocityComponent

@export var character: CharacterBody2D

@export var speed: float = 400
@export var accelaration: float = 8500
@export var decelaration: float = 6000

@export var gravity: float = 1000
@export var fall_gravity: float = 2000
@export var jump_velocity: float = -1000

@export var apex_gravity_multiplier: float = 0.6
@export var velocity_treshold: float = 1.3

var looking_left: bool = false
