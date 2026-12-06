extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = $Button
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)
	pass # Replace with function body.


func _button_pressed():
	print("pressed")

func _button_unpressed():
	print("released")
	%ScreenTransition.transition_to("res://options.tscn")
