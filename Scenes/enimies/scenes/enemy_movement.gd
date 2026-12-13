extends Node2D

class_name enemy_movement

@export var speed = 320
var t_speed = 320
@export var distance = 320
var t_distance = 320
@export var _enemy : enemy 
@export var animation_player : AnimationPlayer
@export var sprite : Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	t_speed = speed
	t_distance = distance
	pass # Replace with function body.

var dir : Vector2
func get_target_pos():
	var dist = global_position.distance_to(G._player.global_position)-distance
	var pos = _enemy.global_position + (dir*dist)
	return pos

func _physics_process(delta: float) -> void:
	if G._player == null:
		return
	distance = t_distance/(G.enemy_speed_multiplier**0.5)
	dir = global_position.direction_to(G._player.global_position).normalized()
	if global_position != get_target_pos():
		move(global_position.direction_to(get_target_pos()))
	pass

func move(_dir):
	_enemy.velocity = speed * _dir * get_physics_process_delta_time()*60
	_enemy.move_and_slide()
	pass
