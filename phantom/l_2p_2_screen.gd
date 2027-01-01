extends CanvasLayer

signal unlocked

@export var grid: GridContainer
@export var lights: Array[TextureButton]
@export var start: Button
@export var label: Label

var is_unlocked: bool = false
var clickable: bool = false
var sequence: Array[TextureButton] = []
var step: int = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start.pressed.connect(_start)
	for light in lights:
		light.modulate.a = 0.3
		light.pressed.connect(_on_light_pressed.bind(light))

func _start() -> void:
	if is_unlocked:
		return
	
	start.visible = false
	clickable = false
	step = 0
	sequence.clear()
	
	for n in 5:
		sequence.append(lights.pick_random())
	
	if label:
		label.text = "WATCH. SEQUENCE PLAYING."
	
	await get_tree().create_timer(0.5).timeout
	
	for light in sequence:
		light.modulate.a = 1
		await get_tree().create_timer(0.5).timeout
		light.modulate.a = 0.3
		
	if label:
		label.text = "REPEAT THE SEQUENCE."
	clickable = true
	
	
	
func _on_light_pressed(light: TextureButton) -> void:
	if not clickable or is_unlocked:
		return
	light.modulate.a = 1
	await get_tree().create_timer(0.5).timeout
	light.modulate.a = 0.3
	
	if light == sequence[step]:
		step += 1
		if step == sequence.size():
			is_unlocked = true
			clickable = false
			if label:
				label.text = "SECURITY CLEARED. YOU EARNED A TOKEN."
			unlocked.emit()
	else:
		clickable = false
		if label:
			label.text = "INCORRECT. TRY AGAIN."
		start.visible = true
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
