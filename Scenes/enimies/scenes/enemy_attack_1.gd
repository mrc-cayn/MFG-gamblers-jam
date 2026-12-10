extends Node2D

@export var distance = 320
@export var _enemy : enemy 
@export var animation_player : AnimationPlayer
@export var sprite : Sprite2D
@export var bullet_speed := 360
@export var bullet_scene := preload("res://Scenes/template/scenes/bullet.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if global_position.direction_to(G.player.global_position) <= distance:
		attack()
	pass


func attack():
	var bullet :RigidBody2D= bullet_scene.instantiate()
	var dir = _enemy.global_position.direction_to(G.player.global_position).normalized()
	print(_enemy.global_position)
	bullet.position = _enemy.position + 64*dir
	get_parent().add_sibling(bullet)
	bullet.linear_velocity += dir*bullet_speed
	#bullet.constant_linear_velocity = dir * bullet_speed
