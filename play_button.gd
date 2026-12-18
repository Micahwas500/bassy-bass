extends AnimatedSprite2D
@onready var transition = %ScreenTransition
var where = "res://main.tscn "
var hover = 0 
var hoverdone = 0
var rotatetime = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = $Button
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)


func _button_pressed():
	print("pressed")
	rotatetime = 5

func _button_unpressed():
	print("released")
	rotatetime = -5
	%ScreenTransition.transition_to("")

func _process(delta: float) -> void:
	if rotatetime > 0:
		rotate(-.02)
		scale.x *= 1.01
		scale.y *= 1.01
		rotatetime -= 1
	elif rotatetime < 0:
		rotate(.02)
		scale.x *= .99
		scale.y *= .99
		rotatetime += 1
