extends Area2D


@export var popup_screen: CanvasLayer

func _ready() -> void:
	print("TriggerZone ready! Pickable = ", input_pickable)

func _on_mouse_entered() -> void:
	print("Hovered!")
	if popup_screen:
		popup_screen.show()
	else:
		print("ERROR: popup_screen is not assigned in the Inspector!")

func _on_mouse_exited() -> void:
	if popup_screen:
		popup_screen.hide()

#func _on_button_pressed() -> void:
	#action_completed = true
	#popup_screen.hide()
