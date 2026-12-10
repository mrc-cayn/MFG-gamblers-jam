extends Node

@onready var mult_value: RichTextLabel = $mult_value
@onready var mult: RichTextLabel = $mult
@onready var mult_timer: Timer = $mult_timer
@onready var mult_bar: TextureProgressBar = $MultBar

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	mult_timer.wait_time = G.mult_cooldown
	
	pass # Replace with function body.

func _process(delta: float) -> void:
	mult_timer.wait_time = G.mult_cooldown
	mult_bar.value = G.mult

func _on_mult_timer_timeout() -> void:
	print("lol")
	G.mult += 1
	
	pass # Replace with function body.
