extends Node

var mult :int = 0
var wave :int = 1
@onready var world_environment: WorldEnvironment = $WorldEnvironment
@onready var pause_menu: PopupPanel = $Pause_menu
@export var mult_cooldown := 5
@onready var ui: CanvasLayer = $UI
@export var health := 11
@export var enemy_speed_multiplier := 1.0
@onready var exp: RichTextLabel = $UI/time_left/Exp
@onready var expbar: TextureProgressBar = $UI/time_left/Expbar
@onready var timer: Timer = $UI/time_left/Timer
var player : player

func _ready() -> void:
	player = get_tree().get_first_node_in_group("player")

func _process(delta: float) -> void:
	if expbar.value == 0:
		Scene_manager.change_scene("res://win_screen.tscn")
	if health <= 0:
		Scene_manager.change_scene(Scene_manager.current_scene_path)
		health = 11
	if (get_tree().current_scene.scene_file_path) == "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		ui.visible = false
	if  (get_tree().current_scene.scene_file_path) != "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		ui.visible = true
	#print(G.world_environment.environment.adjustment_saturation)
	health = min(11,health)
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
	
