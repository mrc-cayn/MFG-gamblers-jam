extends CharacterBody2D

class_name player
@onready var player_movement: player_movement = $player_movement
@onready var ablities: player_abilities = $ablities

@export var knockback := 100
@export var mult_multiplier := 1.0
@export var t_mult_cooldown := 5
@export var speed := 160
@export var invincibility := false

func _ready() -> void:
	t_mult_cooldown = G.mult_cooldown
	pass

func damage(amount : int):
	if invincibility == true:
		return
	G.health -= amount

func  _process(delta: float) -> void:
	G.mult_cooldown = t_mult_cooldown/mult_multiplier
	player_movement.speed = speed


func _on_damage_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") == false:
		return
	var _enemy: enemy = body
	var dir := global_position.direction_to(_enemy.global_position)
	var tween := _enemy.create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_method(
		func(speed: float) -> void:
			_enemy.move_and_collide(dir * velocity*knockback * 60*_enemy.get_physics_process_delta_time()),
		500.0,
		0.0,
		0.4
	).set_trans(Tween.TRANS_QUART).set_ease(Tween.EASE_OUT)
	pass # Replace with function body.
