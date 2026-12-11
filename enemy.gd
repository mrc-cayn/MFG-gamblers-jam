extends CharacterBody2D

class_name enemy
@export var _enemy_movement: enemy_movement
@export var _enemy_attack: enemy_attack
@export var health := 3
@export var speed_multiplier = 1
@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var gpu_particles_2d: GPUParticles2D = $GPUParticles2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func damage(amount):
	health -= amount
	health = max(0,health)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	modulate.s = 2/(health+1)
	if health <= 0:
		die()
	pass

func die():
	gpu_particles_2d.emitting = true
	gpu_particles_2d.reparent(get_parent())
	queue_free()

func attack():
	pass
