extends Node

class_name player_abilities
@onready var player_movement: player_movement = $"../player_movement"

@onready var _player: player= $".."
@onready var sprite: Sprite2D = $"../Sprite"
@onready var collision: CollisionShape2D = $"../Collision"
@onready var ability_tracker: ability_tracker= $"../ability tracker"


@export var speed:= ["speed",2,2,20]
@export var mult_multiplier := ["mult_multiplier",-3,10,10]
@export var armour := ["armour",2,true,10]


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func apply_ability(type:String,cost:int,
multiplier:float = 1,time:float = 0.0 ,target:player = _player,type2:String =""):
	if ability_tracker.get(type) == true:
		return
	if G.mult < cost:
		print("non_allowed")
		return
	G.mult -= cost
	
	if type == "speed":
		set_player_value(type,multiplier,time)
		ability_tracker.show_ability(type,time)
	
	if type == "mult_multiplier":
		set_player_value("speed",1/multiplier,time)
		G.health += 2
		ability_tracker.show_ability(type,time)
	
	if type == "armour":
		set_player_value("invincibility",true,time)
		ability_tracker.show_ability(type,time)
	pass

func set_player_value(_type:String,
_multiplier = 1,_time:float = 0.0 ,_target:player = _player):
	
	var _temp_value = _target.get(_type)
	if _multiplier is float:
		_target.set(_type,_target.get(_type)*_multiplier)
	if _multiplier is bool:
		_target.set(_type,_multiplier)
	await get_tree().create_timer(_time).timeout
	_target.set(_type,_temp_value)
	if _type == "speed":
		_target.set(_type,160)
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("e"):
		apply_ability.callv(speed)
	if Input.is_action_just_pressed("q"):
		apply_ability.callv(mult_multiplier)
	if Input.is_action_just_pressed("3"):
		apply_ability.callv(armour)
	pass
