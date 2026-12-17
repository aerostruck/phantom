extends Node2D



func _on_next_pressed() -> void:
	get_tree().change_scene_to_file("res://room_1.tscn")


func _on_end_pressed() -> void:
	get_tree().change_scene_to_file("res://end.tscn")
