extends Node

class_name player_abilities
@onready var player_movement: player_movement = $"../player_movement"

@onready var _player: player= $".."
@onready var sprite: Sprite2D = $"../Sprite"
@onready var collision: CollisionShape2D = $"../Collision"
@onready var ability_tracker: ability_tracker= $"../ability tracker"


@export var speed:= ["speed",2,3,10]
@export var mult_multiplier := ["mult_multiplier",-3,3,6]
@export var armour := ["armour",3,true,10]
@export var attract := ["attract",-5,1.5,10]
@export var stun := ["attract",1,10]
@export var stun_scene := preload("res://Scenes/player/scenes/stun.tscn")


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
		G.health += 5
		ability_tracker.show_ability(type,time)
		_player.mult_multiplier = multiplier
		await get_tree().create_timer(time)
		_player.mult_multiplier = 1
	
	if type == "armour":
		set_player_value("invincibility",true,time)
		ability_tracker.show_ability(type,time)
	
	if type == "attract":
		G.enemy_speed_multiplier = multiplier
		ability_tracker.show_ability(type,time)
		await get_tree().create_timer(time).timeout
		G.enemy_speed_multiplier = 1
	
	if type == "stun":
		var stun_object:aoe_attack = stun_scene.instantiate()
		stun_object.global_position = _player.global_position
		get_parent().get_parent().add_sibling(stun_object)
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
	if Input.is_action_just_pressed("4"):
		apply_ability.callv(attract)
	if Input.is_action_just_pressed("1"):
		apply_ability.callv(stun)
	pass
