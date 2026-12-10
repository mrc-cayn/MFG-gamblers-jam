extends CharacterBody2D

class_name player
@onready var player_movement: player_movement = $player_movement
@onready var ablities: player_abilities = $ablities

@export var mult_multiplier := 1.0
@export var speed := 160
@export var invincibility := false

func _ready() -> void:
	pass

func damage(amount : int):
	if invincibility == true:
		return
	G.health -= amount

func  _process(delta: float) -> void:
	G.mult_cooldown = 15/mult_multiplier
	player_movement.speed = speed
