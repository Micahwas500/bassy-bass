extends AnimatedSprite2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var save := ConfigFile.new()
var firsttime = 1
var rotatetime = 0

func _ready() -> void:
	var button = $Buttonupanddown
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)
	pass # Replace with function body.


func _button_pressed():
	print("pressed")
	rotatetime = 5


func _button_unpressed():
	print("released")
	rotatetime = -5
	save.load(SAVE_PATH)
	for whichtime in save.get_sections():
		firsttime = save.get_value(whichtime, "firsttime")
	if firsttime == 1:
		print("this is value gotten: ", firsttime)
		save.set_value("save", "firsttime", 0)
		save.save(SAVE_PATH)
	%ScreenTransition.transition_to("res://title2dnode.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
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
	pass
