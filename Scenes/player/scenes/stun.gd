extends Area2D

class_name aoe_attack

@onready var _damage_area: damage_area = $damage_area
@onready var collision_shape_2d: CollisionShape2D = $damage_area/CollisionShape2D
var objects = []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var tween = get_tree().create_tween()
	print("lol")
	tween.tween_property(G.world_environment,"environment:adjustment_saturation"
	,0,2)
	await tween.finished
	tween.tween_property(G.world_environment,"environment:adjustment_saturation"
	,1,0.5)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	objects = _damage_area.get_overlapping_bodies()
	print(objects)
	pass
