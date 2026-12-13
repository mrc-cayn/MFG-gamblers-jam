extends Node2D

class_name  ability_tracker
@export var fade_time := 0.05

@export var speed := false
@export var mult_multiplier := false 
@export var stun := false
@export var explode := false
@export var armour := false
@export var attract := false
@export var ultimate := false
var _list := ["speed","stun","explode","armour","attract","ultimate","mult_multiplier"]


func show_ability(ability:String,time:float):
	
	set(ability,true)
	var icon :Node2D= get_node(ability+"_node")
	if icon == null:
		return
	var tween = get_tree().create_tween().set_parallel(true)
	var _tween = get_tree().create_tween()
	tween.tween_property(icon,"modulate:a",1,2)
	await get_tree().create_timer(time-fade_time*time).timeout
	print(icon,"dsi")
	#tween.tween_property(icon,"modulate:a",0,1)
	icon.modulate.a = 0
	set(ability,false)
	#tween.set_ease(Tween.EASE_IN)
	#tween.set_trans(Tween.TRANS_SINE)
	#tween.tween_property(icon,"modulate:a",0,3)
	#_tween.set_ease(Tween.EASE_OUT)
	#_tween.set_trans(Tween.TRANS_SINE)
	#_tween.tween_property(icon,"modulate:a","modulate:a",fade_time)
	pass

func _ready() -> void:
	for ability in _list:
		if get(ability) == false:
			_hide(ability)

func _process(delta: float) -> void:
	pass

func _hide(node:String):
	var _node :Node2D= get_node(node+"_node")
	if _node == null:
		return
	_node.modulate.a = 0
