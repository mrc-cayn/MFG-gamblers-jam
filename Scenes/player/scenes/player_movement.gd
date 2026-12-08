extends Node

class_name player_movement

@onready var player: player = $".."
@export var speed := 240.0

var dir := Vector2(0,0)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	dir = get_mouse_dir()
	move(dir)
	pass

func move(_dir):
	player.velocity = speed * dir
	player.move_and_slide()

func get_mouse_dir() -> Vector2:
	var pos = player.get_global_mouse_position()
	var distance := pos.distance_to(player.global_position)
	if distance <= 100 :
		return Vector2(0,0)
	var _dir : Vector2 = player.global_position.direction_to(pos).normalized()
	return _dir
