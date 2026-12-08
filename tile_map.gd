extends TileMap

var _player : player

func _ready() -> void:
	_player = G.player

func _process(delta: float) -> void:
	var diff = abs(_player.global_position-global_position)
	var sign = sign(global_position.direction_to(_player.global_position))
	print(diff)
	if diff.x >= 160:
		global_position.x += 160 * sign.x
		print(global_position.x + 160 * sign.x)
	if diff.y >= 160:
		global_position.y += 160 * (sign.y)
		print(160 * sign.y)
	pass
