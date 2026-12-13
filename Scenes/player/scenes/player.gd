extends CharacterBody2D

class_name player
@onready var _player_movement: player_movement = $player_movement
@onready var ablities: player_abilities = $ablities

@export var knockback := 1.3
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
	_player_movement.speed = speed


func _on_damage_area_body_entered(body: Node2D) -> void:
	if body.is_in_group("enemy") == false:
		return
	var _enemy: enemy = body
	G.shake_camera(15)
	var dir := global_position.direction_to(_enemy.global_position)
	var tween = get_tree().create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.set_trans(Tween.TRANS_EXPO)
	tween.tween_property(_enemy,"global_position",
	(_enemy.global_position + dir + velocity)*knockback,0.5)
	pass # Replace with function body.
