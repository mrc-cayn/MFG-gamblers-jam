extends CharacterBody2D

class_name enemy

@export var health := 3

@onready var sprite: Sprite2D = $Sprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer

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
	queue_free()

func attack():
	pass
