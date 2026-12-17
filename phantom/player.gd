extends CharacterBody2D


const SPEED = 300.0
#const JUMP_VELOCITY = -400.0

func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

func _physics_process(delta: float) -> void:
	
	var input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("Up"):
		input_vector.y -= 1
		$Sprite2D.play("walk_backward")
	elif Input.is_action_pressed("Down"):
		input_vector.y += 1
		$Sprite2D.play("walk_forward")
	elif Input.is_action_pressed("Right"):
		input_vector.x += 1
		$Sprite2D.play("walk_right")
	elif Input.is_action_pressed("Left"):
		input_vector.x -= 1
		$Sprite2D.play("walk_left")
	else:
		$Sprite2D.play("idle")
	
	velocity = input_vector * 300

	

	move_and_slide()
	


func _on_l_1p_2_trigger_mouse_entered() -> void:
	pass # Replace with function body.


func _on_l_1p_3_trigger_mouse_entered() -> void:
	pass # Replace with function body.
