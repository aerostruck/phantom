extends CanvasLayer

signal unlocked

@export var keypad: GridContainer
@export var keys: Array[TextureButton]
@export var status: Label
@export var correct: String = "69243"

var entered: String = ""
var is_unlocked: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	status.text = "__ __ __ __ __"
	for key in keys:
		if key is TextureButton:
			key.pressed.connect(_on_key_pressed.bind(String(key.name)))

func _on_key_pressed(key: String) -> void:
	if is_unlocked:
		return
	if key == "CLR":
		entered = ""
		status.text = "__ __ __ __"
	elif key == "OK":
		_check_code()
	elif entered.length() < correct.length():
		entered += key
		if entered.length() == 1:
			status.text = entered[0] + " " + "__ __ __ __"
		elif entered.length() == 2:
			status.text = entered[0] + " " + entered[1] + " " + "__ __ __"
		elif entered.length() == 3:
			status.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + "__ __"
		elif entered.length() == 4:
			status.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + entered[3] + " " + "__"
		elif entered.length() == 5:
			status.text = entered[0] + " " + entered[1] + " " +  entered[2] + " " + entered[3] + " " + entered[4]
		

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _check_code() -> void:
	if entered == correct:
		is_unlocked = true
		status.text = "OPEN"
		unlocked.emit()
	else:
		status.text = "ERR"
		await get_tree().create_timer(0.5).timeout
		status.text = "TRY AGAIN"
		await get_tree().create_timer(0.5).timeout
		entered = ""
		status.text = "__ __ __ __ __"
