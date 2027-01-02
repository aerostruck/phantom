extends CanvasLayer

signal unlocked

@export var keypad: GridContainer
@export var keys: Array[TextureButton]
@export var status: Label
@export var correct: String = "69243"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
