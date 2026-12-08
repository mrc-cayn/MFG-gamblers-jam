extends CharacterBody2D

class_name player
@onready var player_movement: player_movement = $player_movement
@onready var ablities: player_abilities = $ablities

@export var mult_multiplier := 1
@export var speed = 240
@
func _ready() -> void:
	pass

func  _process(delta: float) -> void:
	G.mult_cooldown = 5/mult_multiplier
	player_movement.speed = speed
