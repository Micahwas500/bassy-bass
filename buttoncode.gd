extends Node
@onready var transition = %ScreenTransition
var where = "res://main.tscn"
var rotatetime = 0


func _button_pressed():
	print("pressed")
	rotatetime = 5
	return rotatetime

func _button_unpressed(where):
	print("released")
	rotatetime = -5
	%ScreenTransition.transition_to(where)
	return rotatetime
