extends CanvasLayer

@export var status: Label
@export var check: Button
@export var required: int = 5
@export var tokens: Array[CanvasItem]
@export var result_pass: Label
@export var result_fail: Label
@export var main_screen: Panel
@export var result: Label
@export var next_room_label: Label
@export var golden_key_1: Sprite2D
@export var next_button: Button
@export var door: TileMapLayer
@export var door_arrow: Sprite2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	check.pressed.connect(_on_check_pressed)


func _on_check_pressed() -> void:
	var count:int = 0
	for token in tokens:
		if token.visible:
			count += 1
		if count >= required:
			if result_pass:
				result_fail.visible = false
				result_pass.visible = true
				next_button.visible = true
		elif count < required:
			if result_fail:
				result_fail.visible = true


func _on_button_3_pressed() -> void:
	status.visible = false
	check.visible = false
	result_pass.visible = false
	main_screen.visible = true
	if main_screen:
		await get_tree().create_timer(1).timeout
		result.visible = true
		door_arrow.visible = true
		await get_tree().create_timer(1).timeout
		golden_key_1.visible = true
		await get_tree().create_timer(1).timeout
		next_room_label.visible = true
		door.visible = false
		
