extends Node2D

class_name enemy_attack

@export var distance = 320
@export var _enemy : enemy 
@export var animation_player : AnimationPlayer
@onready var attack_timer: Timer = $attack_timer
@export var sprite : Sprite2D
@export var attack_cooldown : float = 0.3
@export var t_attack_cooldown : float = 0.3
@export var attack_time : float = 0.5
@export var bullet_speed := 360
@export var t_bullet_speed := 360
@export var bullet_scene := preload("res://Scenes/template/scenes/bullet.tscn")


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	attack_timer.wait_time = attack_time
	t_bullet_speed = bullet_speed
	t_attack_cooldown = attack_cooldown
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if G._player == null:
		return
	bullet_speed = t_bullet_speed * G.enemy_speed_multiplier**2
	attack_cooldown = t_attack_cooldown/(G.enemy_speed_multiplier**2)
	if global_position.distance_to(G._player.global_position) <= distance and \
	attack_timer.time_left > 0.0:
		attack()
	pass


func attack():
	if randf() > 0.1 :
		return
	var bullet :RigidBody2D= bullet_scene.instantiate()
	var dir = _enemy.global_position.direction_to(G._player.global_position).normalized()
	bullet.position = _enemy.position + 72*dir
	get_parent().add_sibling(bullet)
	bullet.linear_velocity += dir*bullet_speed
	#bullet.constant_linear_velocity = dir * bullet_speed


func _on_attack_timer_timeout() -> void:
	await get_tree().create_timer(attack_cooldown).timeout
	attack_timer.start()
	pass # Replace with function body.
