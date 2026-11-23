extends CharacterBody2D


#const SPEED = 300.0
#const JUMP_VELOCITY = -400.0

func _ready() -> void:
	motion_mode = CharacterBody2D.MOTION_MODE_FLOATING

func _physics_process(delta: float) -> void:
	
	var input_vector = Vector2.ZERO
	
	if Input.is_action_pressed("ui_up"):
		input_vector.y -= 1
	elif Input.is_action_pressed("ui_down"):
		input_vector.y += 1
	elif Input.is_action_pressed("ui_right"):
		input_vector.x += 1
	elif Input.is_action_pressed("ui_left"):
		input_vector.x -= 1
	
	velocity = input_vector * 300
	
	#var direction := Input.get_vector("Left", "Right", "Up", "Down")
	#print(direction)
	#
	#
	#if direction:
		#velocity = direction * SPEED
	#else:
		#velocity = velocity.move_toward(Vector2.ZERO, SPEED)

	move_and_slide()
