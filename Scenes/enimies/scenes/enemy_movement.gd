extends Node2D

@export var speed = 320
@export var distance = 320
@export var _enemy : enemy 
@export var animation_player : AnimationPlayer
@export var sprite : Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	move()
	pass

func move():
	pass
