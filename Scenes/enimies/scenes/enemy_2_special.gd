extends Area2D


var enimies :Array[enemy]= []

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.s

func _process(delta: float) -> void:
	#enimies.
	pass

func _physics_process(delta: float) -> void:
	set_enemies()
	draw_support_lines()
	#queue_redraw()
	pass

func draw_support_lines():
	for _enemy in enimies:
		if _enemy == null:
			return
		_enemy.speed_multiplier = 3
	pass

func set_enemies():
	var l = get_overlapping_bodies()
	for obj in l:
		if obj.is_in_group("enemy"):
			enimies.append(obj)
