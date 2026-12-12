extends Area2D

class_name aoe_attack
@onready var _damage_area: damage_area = $damage_area
@export var stun_time := 1

@onready var collision_shape_2d: CollisionShape2D = $damage_area/CollisionShape2D
var objects = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().physics_frame
	await get_tree().physics_frame
	var tween = get_tree().create_tween()
	objects = get_overlapping_bodies()
	stun()
	tween.tween_property(G.world_environment,"environment:adjustment_saturation"
	,0,0.5)
	tween.tween_property(G.world_environment,"environment:adjustment_saturation"
	,1,0.2)
	pass # Replace with function body.

func stun():
	var enimies : Array[enemy] =[]
	for obj in objects:
		if obj.is_in_group("enemy"):
			enimies.append(obj)
	for _enemy in enimies:
		if _enemy == null:
			continue
		_enemy.health -= 1
		#while get_tree().create_timer(stun_time).time_left != 0 and\
		#_enemy != null:
			#_enemy.velocity = Vector2.ZERO
		_enemy._enemy_movement.t_speed /= 100
		if _enemy._enemy_attack != null:
			_enemy._enemy_attack.t_attack_cooldown /= 100
		await get_tree().create_timer(stun_time).timeout
		if _enemy == null:
			continue
		_enemy._enemy_movement.t_speed *= 10
		if _enemy._enemy_attack != null:
			_enemy._enemy_attack.t_attack_cooldown *= 100
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
