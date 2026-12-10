extends Node2D

class_name spawner

@onready var spawn_timer: Timer = $spawn_timer
@onready var wave_timer: Timer = $wave_timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func spawn(scene_path : String):
	print("spawned,",scene_path)
	var packed_scene : PackedScene = load(scene_path)
	var object : Node2D = packed_scene.instantiate()
	get_parent().get_parent().get_parent().add_child(object)
	object.global_position = global_position

func _on_spawn_timer_timeout() -> void:
	print("f")
	if G.wave >= 1:
		print("fg")
		spawn("res://Scenes/enimies/scenes/enemy_1.tscn")
	pass # Replace with function body.


func _on_wave_timer_timeout() -> void:
	G.wave += 1
	pass # Replace with function body.
