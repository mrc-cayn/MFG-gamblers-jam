extends CharacterBody2D

class_name enemy
@export var _enemy_movement: enemy_movement
@export var _enemy_attack: enemy_attack
@export var health := 3
@export var speed_multiplier = 1
@export var buffed := false
@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D

var max_helath := 1
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	max_helath = health
	pass # Replace with function body.

func damage(amount):
	health -= amount
	health = max(0,health)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if speed_multiplier > 1 and not buffed:
		_enemy_movement.t_speed *= speed_multiplier
		speed_multiplier = 1
		buffed = true
		$GPUParticles2D2.emitting = true
	
	modulate.s = 0.5*(max_helath-health)
	if health <= 0:
		die()
	pass

func die():
	gpu_particles_2d.emitting = true
	gpu_particles_2d.reparent(get_parent())
	queue_free()
