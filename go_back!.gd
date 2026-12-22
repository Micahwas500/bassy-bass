extends AnimatedSprite2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var save := ConfigFile.new()
var firsttime = 1
var rotatetime = 0
var eof_reached = false
var line_number = 0
var info = "this is a sample line, if this shows up, worry"
var current_line_data
var where_is = 0
var file = FileAccess.open(SAVE_PATH, FileAccess.READ)

func _ready() -> void:
	var button = $Buttonupanddown
	button.button_down.connect(_button_pressed)
	button.button_up.connect(_button_unpressed)
	pass # Replace with function body.

func _button_pressed():
	print("pressed")
	rotatetime = 5


func find_line_number(string, file):
	if file.get_position() != 0:
		print("shouldnt be 0 ", file.get_position())
		file.seek(0)
	else:
		print("should be zero ", file.get_position())
	var wholesave = file.get_as_text()
	print("position gotten: ", wholesave.find(string))
	print("this is wholesave ", wholesave)
	if wholesave.find(string) != -1:
		var where_is_it = wholesave.find(string)
		return where_is_it
	else:
		print('no string within apparently because value was wholesave.find(string)')
		file.seek(0)
		var where_is_it = 0
		while not file.get_8() == "" or file.eof_reached():
			where_is_it = file.get_8()
		return where_is_it

func save_to_file(content):
	var location = find_line_number("Firsttime=", FileAccess.open(SAVE_PATH, FileAccess.READ))
	file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	print("save!")
	if file.get_position() != 0:
		file.seek(0)
	print("save position in file: ", location)
	if location != 0:
		file.seek(location)
		current_line_data = file.get_line()
	file.store_line(content)

func load_from_file(whatitwants):
	file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if FileAccess.file_exists(SAVE_PATH):
		print("just in case. moving to 0")
		file.seek(0)
		where_is = 0
		print("YO IT EXISTS!!!!!!!!!!")
		where_is = find_line_number(whatitwants, file)
		print("location in file before changing ",where_is)
		if where_is != 0 or where_is == -1:
			file.seek(where_is)
			print("this is at positon ", where_is)
			info = file.get_line()
			print("pre parsing out number: ", info)
			var parsedinfo = info.to_int()
			print("parsed! ", parsedinfo)
			file.close()
			return parsedinfo
	else:
		print("no file (load from file error)")
		return 


func _button_unpressed():
	print("released")
	rotatetime = -5
	firsttime = load_from_file("Firsttime=")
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
# sorry past me that took like 5 days 
