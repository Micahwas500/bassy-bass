extends AnimatedSprite2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var save := ConfigFile.new()
@export var firsttime = 1
var rotatetime = 0

func _ready() -> void:
	var button = $Buttonupanddown
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)
	pass # Replace with function body.

func _button_pressed():
	print("pressed")
	rotatetime = 5


func save_to_file(content):
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	var line_number = 0
	file.store_line(content)

func load_from_file():
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	var content = file.get_as_text()
	var line_number = 0
	if file.file_exists(SAVE_PATH):
		print("YO IT EXISTS!!!!!!!!!!")
	return content

func _button_unpressed():
	print("released")
	rotatetime = -5
	load_from_file()
	if firsttime == 1:
		print("this is value gotten: ", firsttime)
		firsttime = 0
		print("changed to ", firsttime)
		save_to_file("Firsttime=0")
		print("this is the first time value after changing: ", firsttime)
		%ScreenTransition.transition_to("res://title2dnode.tscn")
	elif firsttime == 0:
		%ScreenTransition.transition_to("res://title2dnode.tscn")
	else:
		print("OHNO check go_back!.gd")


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
# NO CRASH TIME TO FIGURE OUT PARSING :(
