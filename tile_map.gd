extends TileMap

var _player : player

func _ready() -> void:
	_player = G._player

func _process(delta: float) -> void:
	_player = G._player
	var diff = abs(_player.global_position-global_position)
	var sign = sign(global_position.direction_to(_player.global_position))
	if diff.x >= 160:
		global_position.x += 160 * sign.x
	if diff.y >= 160:
		global_position.y += 160 * (sign.y)
	pass
