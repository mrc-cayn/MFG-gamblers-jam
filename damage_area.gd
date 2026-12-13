extends Area2D

class_name damage_area


@export var damage_amount := 1
@export var enemy_only := false
@export var source : Node2D

func _ready() -> void:
	if source != null:
		get_tree().create_tween().tween_property(source,"modulate:a",0,7)
		await get_tree().create_timer(5).timeout
		source.queue_free()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		if enemy_only == true:
			return
		damage_player(body,damage_amount)
	if body.is_in_group("enemy"):
		damage_enemy(body,damage_amount)
	pass # Replace with function body.

func damage_player(body : player,amount:int):
	#print("player_damage",amount)
	body.damage(damage_amount)
	G.shake_camera()
	Audio.play_sfx("res://assets/audio/sfx/hit.wav")
	if source != null:
		hit_anim()
	queue_free()

func damage_enemy(body : enemy,amount:int):
	body.damage(damage_amount)
	Audio.play_sfx("res://assets/audio/sfx/hit.wav")
	if source != null:
		hit_anim()


func hit_anim():
	$"../GPUParticles2D".emitting = true
	$"../GPUParticles2D".reparent(get_parent())
	get_tree().create_tween().tween_property(source,"modulate:a",0,0.1)
	await get_tree().create_timer(0.15).timeout
	source.queue_free()
