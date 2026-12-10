extends Node

var mult :int = 0
@export var mult_cooldown := 15
@export var health := 11
var player : player

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	health = min(11,health)
	mult = min(11,mult)
