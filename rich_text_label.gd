extends RichTextLabel

class_name show_fx

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	pass # Replace with function body.

func show_fx(amount : int,color : Color):
	text = str('[shake][b]['+'color=#'+str(color.to_rgba32())+']'+str(amount)+'[/color][/b][/shake]')
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
