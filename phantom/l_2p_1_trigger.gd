extends Area2D


@export var popup_screen: CanvasLayer
	

func _on_button_pressed() -> void:
	popup_screen.hide()
	


func _on_scroll_1_pressed() -> void:
	if popup_screen:
		popup_screen.show()
