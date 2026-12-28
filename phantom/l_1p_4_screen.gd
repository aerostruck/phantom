extends CanvasLayer

signal unlocked

@export var answer_1: Button
@export var answer_2: Button
@export var answer_3: Button
@export var answer_4: Button

@export var check_1: Sprite2D
@export var check_2: Sprite2D
@export var check_3: Sprite2D
@export var check_4: Sprite2D

var correct_count: int = 0
@export var token_1: Sprite2D
@export var token_2: Sprite2D

func _ready() -> void:
	check_1.visible = false
	check_2.visible = false
	check_3.visible = false
	check_4.visible = false
	token_1.visible = false
	token_2.visible = false
	

	answer_1.pressed.connect(_on_correct_answer_pressed.bind(check_1))
	answer_2.pressed.connect(_on_correct_answer_pressed.bind(check_2))
	answer_3.pressed.connect(_on_correct_answer_pressed.bind(check_3))
	answer_4.pressed.connect(_on_correct_answer_pressed.bind(check_4))
	
	#for button in $Q1.get_children():
		#button.add_to_group("Q1_Buttons")
	#for button in $Q2.get_children():
		#button.add_to_group("Q2_Buttons")
	#for button in $Q3.get_children():
		#button.add_to_group("Q3_Buttons")
	#for button in $Q4.get_children():
		#button.add_to_group("Q4_Buttons")


func _on_correct_answer_pressed(checkmark: Sprite2D) -> void:
	if checkmark.visible:
		return
	
	checkmark.visible = true
	correct_count += 1
	
	if correct_count == 2:
		token_1.visible = true
	elif correct_count == 4:
		token_2.visible = true
		unlocked.emit()
