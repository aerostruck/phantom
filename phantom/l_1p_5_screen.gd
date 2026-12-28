extends CanvasLayer

signal unlocked

@export var pipe: Control
@export var status_label:Label

var is_unlocked: bool = false

func _ready() -> void:
	for tile in pipe.get_children():
		if tile is Button and tile.name != "Tile_5":
			tile.rotation_degrees = [90, 180, 270].pick_random()
			tile.pressed.connect(_on_tile_pressed.bind(tile))
	

func _on_tile_pressed(tile:Button) -> void:
	if is_unlocked:
		return
	tile.rotation_degrees += 90
	if tile.rotation_degrees >= 360:
		tile.rotation_degrees = 0
	_check_win()

func _check_win() -> void:
	for tile in pipe.get_children():
		if tile is Button and tile.name != "Tile_5":
			if tile.rotation_degrees != 0:
				return
	is_unlocked = true
	if status_label:
		status_label.visible = true
	unlocked.emit()
