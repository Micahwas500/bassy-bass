extends AnimatedSprite2D
@onready var transition = %ScreenTransition
var hover = 0 
var hoverdone = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = $Button
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)


func _button_pressed():
	print("pressed")

func _button_unpressed():
	print("released")
