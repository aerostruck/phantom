extends CanvasLayer

signal unlocked

@export var correct: String = "3489"
@export var display: Label
@export var grid: GridContainer
@export var achievement_label: Label

var entered: String = ""
var is_unlocked: bool = false

func _ready() -> void:
	achievement_label.visible = false
	display.text = "__ __ __ __"
	for button in grid.get_children():
		if button is Button:
			button.pressed.connect(_on_key_pressed.bind(String(button.name)))
			
func _on_key_pressed(key:String) -> void:
	if is_unlocked:
		return
	if key == "CLR":
		entered = ""
		display.text = "__ __ __ __"
	elif key == "OK":
		_check_code()
	elif entered.length() < correct.length():
		entered += key
		if entered.length() == 1:
			display.text = entered[0] + " " + "__ __ __"
		elif entered.length() == 2:
			display.text = entered[0] + " " + entered[1] + " " + "__ __"
		elif entered.length() == 3:
			display.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + "__"
		elif entered.length() == 4:
			display.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + entered[3]
		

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
		display.text = "__ __ __ __"
		
		
	
