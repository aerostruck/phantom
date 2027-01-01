extends CanvasLayer

signal unlocked

@export var area: Control
@export var player: ColorRect
@export var download: ProgressBar
@export var viruses: Array[ColorRect]
@export var status: Label
@export var original_status: Label

var is_unlocked: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	download.value = 0
	#download.step = 0
	for virus in viruses:
		_reset_virus(virus)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not visible or is_unlocked:
		return
	var mouse_x: float = area.get_local_mouse_position().x - player.size.x / 2.0
	player.position.x = clamp(mouse_x, 0, area.size.x - player.size.x)
	download.value += 8 * delta
	if download.value >= download.max_value:
		is_unlocked = true
		original_status.visible = false
		status.visible = true
		unlocked.emit()
		return
	for virus in viruses:
		virus.position.y += 260 * delta
		if player.get_rect().intersects(virus.get_rect()):
			download.value -= 5 
			_reset_virus(virus)
		elif virus.position.y > area.size.y:
			_reset_virus(virus)
		#await get_tree().create_timer(0.5).timeout
	
func _reset_virus(virus: ColorRect) -> void:
	virus.position.x = randf_range(0, area.size.x - virus.size.x)
	virus.position.y = randf_range(-400,-60)
