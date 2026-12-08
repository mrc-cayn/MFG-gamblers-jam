extends Node

class_name player_abilities
@onready var player_movement: player_movement = $"../player_movement"

@onready var _player: player= $".."
@onready var sprite: Sprite2D = $"../Sprite"
@onready var collision: CollisionShape2D = $"../Collision"


@export var temp_speed_up := ["speed",2,2,20]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func apply_ability(type:String,cost:int,
multiplier:float = 1,time:float = 0.0 ,target:player = _player,type2:String =""):
	G.mult -= cost
	
	if type == "speed":
		set_player_value("speed",2,20)
	
	if type == "mult_multiplier":
		set_player_value("speed",0.5,10)
		set_player_value("mult_multiplier",2,10)
	
	pass

func set_player_value(type:String,
multiplier:float = 1,time:float = 0.0 ,target:player = _player):
	var temp_value = target.get(type)
	target.set(type,target.get(type)*multiplier)
	await get_tree().create_timer(time).timeout
	target.set(type,temp_value)
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e"):
		apply_ability.callv(temp_speed_up)
	pass
