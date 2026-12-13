extends Node

class_name player_abilities

@onready var _player: player= $".."
@onready var sprite: Sprite2D = $"../Sprite"
@onready var collision: CollisionShape2D = $"../Collision"
@onready var _ability_tracker: ability_tracker= $"../ability tracker"


@export var speed:= ["speed",2,3,15]
@export var mult_multiplier := ["mult_multiplier",-3,2,6]
@export var armour := ["armour",3,true,7]
@export var attract := ["attract",-3,2,8]
@export var stun := ["stun",1,1]
@export var explode := ["explode",5,1]
@export var stun_scene := preload("res://Scenes/player/scenes/stun.tscn")
@export var explode_scene := preload("res://Scenes/player/scenes/explode.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func apply_ability(type:String,cost:int,
multiplier:float = 1,time:float = 0.0 ,target:player = _player,type2:String =""):
	if _ability_tracker.get(type) == true:
		return
	if G.mult < cost:
		print("non_allowed")
		return
	Audio.play_sfx("res://assets/audio/sfx/blipSelect.wav")
	G.mult -= cost
	G.shake_camera()
	if type == "speed":
		set_player_value(type,multiplier,time)
		_ability_tracker.show_ability(type,time)
	
	if type == "mult_multiplier":
		set_player_value("speed",1/multiplier,time)
		G.health += 5
		_ability_tracker.show_ability(type,time)
		_player.mult_multiplier = multiplier
		await get_tree().create_timer(time).timeout
		_player.mult_multiplier = 1
	
	if type == "armour":
		set_player_value("invincibility",true,time)
		_ability_tracker.show_ability(type,time)
	
	if type == "attract":
		G.enemy_speed_multiplier = multiplier 
		_ability_tracker.show_ability(type,time)
		await get_tree().create_timer(time).timeout
		G.enemy_speed_multiplier = 1
	
	if type == "stun":
		var stun_object:aoe_attack = stun_scene.instantiate()
		get_parent().add_sibling(stun_object)
		stun_object.global_position = _player.global_position
	
	if type == "explode":
		G.shake_camera(30,0.4)
		var explode_object = explode_scene.instantiate()
		get_parent().add_sibling(explode_object)
		explode_object.global_position = _player.global_position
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
	if Input.is_action_just_pressed("ui_page_up"):
		G.mult += 1
	if Input.is_action_just_pressed("e"):
		apply_ability.callv(speed)
	if Input.is_action_just_pressed("q"):
		apply_ability.callv(mult_multiplier)
	if Input.is_action_just_pressed("3"):
		apply_ability.callv(armour)
	if Input.is_action_just_pressed("4"):
		apply_ability.callv(attract)
	if Input.is_action_just_pressed("1"):
		Audio.play_sfx("res://assets/audio/sfx/explosion.wav")
		apply_ability.callv(stun)
	if Input.is_action_just_pressed("2"):
		Audio.play_sfx("res://assets/audio/sfx/explosion.wav")
		apply_ability.callv(explode)
	if Input.is_action_just_pressed("ultimate"):
		
		if G.mult < 11:
			print("non_allowed")
			return
		G.mult -= 11
		Audio.play_sfx("res://assets/audio/sfx/blipSelect.wav")
		G.shake_camera(10,10)
		G.enemy_speed_multiplier = 0.5
		set_player_value("speed",10,10)
		set_player_value("knockback",10,10)
		set_player_value("invincibility",true,10)
		for x in range(20):
			
			set_player_value("speed",10,10)
			await get_tree().create_timer(0.1).timeout
			var stun_object:aoe_attack = stun_scene.instantiate()
			get_parent().add_sibling(stun_object)
			stun_object.global_position = _player.global_position
			await get_tree().create_timer(0.4).timeout
			var explode_object = explode_scene.instantiate()
			get_parent().add_sibling(explode_object)
			explode_object.global_position = _player.global_position
		G.enemy_speed_multiplier = 1
		pass
	pass
