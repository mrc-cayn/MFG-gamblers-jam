extends PopupPanel

@onready var music: HSlider = $Control/music
@onready var sfx: HSlider = $Control/SFX
@onready var master: HSlider = $Control/Master

@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@onready var texture_button: TextureButton = $Control/TextureButton
@onready var texture_button_2: TextureButton = $Control/TextureButton2

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Scene_manager.current_scene_path != "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		self.visible = false
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Scene_manager.current_scene_path == "res://Scenes/Menu's/Main_menu/main_menu.tscn":
		visible = true
	if texture_button_2 == null:
		return
	if texture_button_2.button_pressed:
		self.visible = false
	if texture_button == null:
		return
	if texture_button.button_pressed:
		Scene_manager.change_scene("res://Scenes/Menu's/Main_menu/main_menu.tscn")
		self.visible = false
	pass


func _on_music_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.\
	get_bus_index("Music")\
	,linear_to_db(music.value))
	pass # Replace with function body.


func _on_sfx_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.\
	get_bus_index("SFX")\
	,linear_to_db(sfx.value))
	pass # Replace with function body.


func _on_master_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(AudioServer.\
	get_bus_index("Master")\
	,linear_to_db(master.value))
	pass # Replace with function body.


func _on_sfx_drag_ended(value_changed: bool) -> void:
	audio_stream_player.play()
	pass # Replace with function body.
