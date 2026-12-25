extends AnimatedSprite2D
@onready var transition = %ScreenTransition
var where = "res://options.tscn "
var hover = 0 
var hoverdone = 0
var rotatetime = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = $Button
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)


func _button_pressed():
	rotatetime = %buttonstuff._button_pressed()

func _button_unpressed():
	rotatetime = %Buttonstuff._button_unpressed(where)

func _process(delta: float) -> void:
	var bigdelta = 1/delta
	if rotatetime > 0:
		print("delta is ", delta)
		rotate(-.02)
		$".".scale.x *= bigdelta * 1.01 * delta
		$".".scale.y *= bigdelta * 1.01 * delta
		rotatetime -= bigdelta * delta
		print("rotatetime = ", rotatetime)
	elif rotatetime < 0:
		rotate(.02)
		scale.x *= bigdelta * .99 * delta
		scale.y *= bigdelta * .99 * delta
		rotatetime += 60 * delta
