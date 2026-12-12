extends Node2D

class_name spawner

@onready var spawn_timer: Timer = $spawn_timer
@onready var wave_timer: Timer = $wave_timer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func spawn(scene_path : String):
	var packed_scene : PackedScene = load(scene_path)
	var object : enemy = packed_scene.instantiate()
	object.global_position = global_position + Vector2(randi_range(0,64),randi_range(0,64))
	object.velocity = Vector2.ZERO
	get_parent().get_parent().get_parent().add_child(object)

func _on_spawn_timer_timeout() -> void:
	if G.wave >= 1:
		spawn("res://Scenes/enimies/scenes/enemy_1.tscn")
		spawn("res://Scenes/enimies/scenes/enemy_1.tscn")
	if G.wave >= 2:
		spawn("res://Scenes/enimies/scenes/enemy_2.tscn")
	if G.wave >= 3:
		spawn("res://Scenes/enimies/scenes/enemy_3.tscn")
		spawn("res://Scenes/enimies/scenes/enemy_3.tscn")
		spawn("res://Scenes/enimies/scenes/enemy_3.tscn")
		spawn("res://Scenes/enimies/scenes/enemy_3.tscn")
	pass # Replace with function body.


func _on_wave_timer_timeout() -> void:
	G.wave += 1
	pass # Replace with function body.
