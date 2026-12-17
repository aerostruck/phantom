extends CanvasLayer

signal unlocked

@export var bar: ProgressBar
@export var crank: Button
@export var status: Label
@export var fill: float = 10.0
@export var drain: float = 20.0
var is_unlocked = false

func _ready() -> void:
	bar.min_value = 0
	bar.max_value = 100
	bar.value = 0
	crank.pressed.connect(_on_crank_pressed)
	
func _process(delta: float):
	if not visible or is_unlocked:
		return
	if bar.value > 0:
		bar.value -= drain * delta
	
func _on_crank_pressed():
	if is_unlocked:
		return
	bar.value += fill
	if bar.value >= bar.max_value:
		_complete_generator()
		
func _complete_generator():
	is_unlocked = true
	bar.value = bar.max_value
	if status:
		status.text = "POWER RESTORED! YOU RECEIVED A TOKEN!"
		status.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		status.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	unlocked.emit()
