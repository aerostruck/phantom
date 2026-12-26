extends CanvasLayer

@export var question_1: Label
@export var question_2: Label
@export var question_3: Label
@export var question_4: Label

@export var answer_1: Button
@export var answer_2: Button
@export var answer_3: Button
@export var answer_4: Button

@export var check_1: Sprite2D
@export var check_2: Sprite2D
@export var check_3: Sprite2D
@export var check_4: Sprite2D

func _ready() -> void:
	check_1.visible = false
	check_2.visible = false
	check_3.visible = false
	check_4.visible = false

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

func _on_correct_answer_pressed(correct_btn: Button, clicked_btn: Button, checkmark: Sprite2D) -> void:
	if correct_btn == clicked_btn:
		checkmark.visible = true
	else:
		correct_btn.disabled = true

	
