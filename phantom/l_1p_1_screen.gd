extends CanvasLayer

signal unlocked

@export var correct: String = "1234"
@export var display: Label
@export var grid: GridContainer

var entered: String = ""
