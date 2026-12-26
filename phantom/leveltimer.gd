extends Label


@export var timer: Timer
@export_file("*.tscn") var game_over: String

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.timeout.connect(_time_up)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var total_seconds: int = ceili(timer.time_left)
	var minutes: int = floori(total_seconds/60)
	var seconds: int = total_seconds % 60
	text = "%02d: %02d" % [minutes, seconds]
	
func _time_up() -> void:
	text = "00:00"
	get_tree().change_scene_to_file("res://Misc Scenes/end.tscn")
