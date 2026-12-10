extends Node

class_name player_movement

@onready var _player: player = $".."
@export var speed := 240.0
@onready var gun: Sprite2D = $"../Gun"


var dir := Vector2(0,0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	set_gun_rotation()
	dir = get_mouse_dir()
	move(dir)
	pass


func set_gun_rotation():
	gun.global_rotation = gun.global_position.direction_to(
		_player.get_global_mouse_position()).angle()+PI/2

func move(_dir):
	_player.velocity = speed * dir * get_physics_process_delta_time()*60
	_player.move_and_slide()

func get_mouse_dir() -> Vector2:
	var pos = _player.get_global_mouse_position()
	var distance := pos.distance_to(_player.global_position)
	if distance <= 100 :
		return Vector2(0,0)
	var _dir : Vector2 = _player.global_position.direction_to(pos).normalized()
	return _dir
