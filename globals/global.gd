extends Node

var mult :int = 0
var wave :int = 1
@onready var world_environment: WorldEnvironment = $WorldEnvironment
@export var mult_cooldown := 5
@export var health := 11
@export var enemy_speed_multiplier := 1.0
var player : player

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	#print(G.world_environment.environment.adjustment_saturation)
	health = min(11,health)
	mult = min(11,mult)
