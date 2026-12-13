extends Node

var mult :int = 0
var wave :int = 1
@onready var world_environment: WorldEnvironment = $WorldEnvironment
@onready var pause_menu: PopupPanel = $Pause_menu
@export var mult_cooldown := 5
@onready var ui: CanvasLayer = $UI
@export var health := 11
@export var enemy_speed_multiplier := 1.0
@onready var _exp: RichTextLabel = $UI/time_left/Exp
@onready var expbar: TextureProgressBar = $UI/time_left/Expbar
@onready var timer: Timer = $UI/time_left/Timer
var _player : player

func shake_camera(strength: float = 10.0, duration: float = 0.2) -> void:
	var cam := get_viewport().get_camera_2d()
	if not cam:
		return
	var time := duration
	while time > 0.0 and is_instance_valid(cam):
		var power := strength * (time / duration)
		cam.offset = Vector2(randf_range(-power, power), randf_range(-power, power))
		await get_tree().process_frame
		time -= get_process_delta_time()
	if is_instance_valid(cam):
		cam.offset = Vector2.ZERO

func _ready() -> void:
	_player = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	_player = get_tree().get_first_node_in_group("player")
	if expbar.value == 0:
		Scene_manager.change_scene("uid://6sjypi0r2jh6")
	if health <= 0:
		Engine.time_scale = 0.1
		enemy_speed_multiplier = 1
		Scene_manager.change_scene(Scene_manager.current_scene_path)
		health = 11
	if (get_tree().current_scene.scene_file_path) == "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		ui.visible = false
	if  (get_tree().current_scene.scene_file_path) != "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		ui.visible = true
	#print(G.world_environment.environment.adjustment_saturation)
	health = min(22,health)
	health = max(0,health)
	mult = min(11,mult)
	
	if Input.is_action_just_pressed("escape"):
		pause_menu.visible = not pause_menu.visible
	if pause_menu.visible:
		Engine.time_scale = 0.01
		return
	elif pause_menu.visible == false:
		Engine.time_scale = 1


func _on_timer_timeout() -> void:
	expbar.value -= 1
	pass # Replace with function body.
	
