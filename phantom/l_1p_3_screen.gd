extends CanvasLayer

signal unlocked

@export var correct: String = "BRAIN"
@export var display: Label
@export var grid: VBoxContainer
@export var achievement_label: Label

var entered: String = ""
var is_unlocked: bool = false


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	display.text = "__ __ __ __ __"
	for row in grid.get_children():
		for button in row.get_children():
			if button is Button:
				button.pressed.connect(_on_key_pressed.bind(String(button.name)))


func _on_key_pressed(key:String) -> void:
	if is_unlocked:
		return
	elif entered.length() < correct.length():
		entered += key
		if entered.length() == 1:
			display.text = entered[0] + " " + "__ __ __ __"
		elif entered.length() == 2:
			display.text = entered[0] + " " + entered[1] + " " + "__ __ __"
		elif entered.length() == 3:
			display.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + "__ __"
		elif entered.length() == 4:
			display.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + entered[3] + " " + "__"
		elif entered.length() == 5:
			display.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + entered[3] + " " + entered[4]
			_check_code()

func _check_code() -> void:
	if entered == correct:
		is_unlocked = true
		display.text = "OPEN"
		unlocked.emit()
		achievement_label.visible = true
	else:
		display.text = "ERR"
		await get_tree().create_timer(0.5).timeout
		display.text = "TRY AGAIN"
		await get_tree().create_timer(0.5).timeout
		entered = ""
		display.text = "__ __ __ __ __"
