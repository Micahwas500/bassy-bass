extends Node2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var info = 1
var line_number = 1
var firsttime = ""
var current_line_data


# wow i was never figuring this out, thanks godot docs!
# i hope this absolute bullshit im cooking up will work
# it is SO close
# writing works but not reading, very good, but i need it to WORK
func find_line_number(string, file):
	var not_done = 0
	if file.get_position() != 0:
		file.seek(0)
	while not file.eof_reached():
		line_number += 1 
		print("you are on line:", line_number)
		current_line_data = file.get_line()
		if current_line_data == string or current_line_data == "": 
			return line_number
	if file.eof_reached and not_done == 1:
		return line_number

func save_to_file(content):
	var file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	find_line_number("Firsttime=", file)
	print("save!")
	print("save line: ", line_number)
	file.store_line(content)

func load_from_file(whatitwants):
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file.file_exists(SAVE_PATH):
		print("YO IT EXISTS!!!!!!!!!!")
		find_line_number(whatitwants, file)
		print("line number before changing ",line_number)
		while line_number >= 1:
			line_number -= 1
			print("this is going through line ", line_number)
			var current_line_text = file.get_line()
			print(current_line_text)
			info = current_line_text
	return info


# check variable!
func _ready() -> void:
	print("this, most likely should be 1, is the first time value pre changing: ", firsttime)
	load_from_file("Firsttime=")
	print("this is info ", info)
	if firsttime != "firsttime=1" or firsttime != "firsttime=0":
		print("ohno!: No file")
	if firsttime != "firsttime=0":
		firsttime = "firsttime=1"
		print("it wasnt 1")
		save_to_file("Firsttime=1")
		print("this is the first time value after changing: ", firsttime)

# all frames but only actually RUNS once. works shockingly well
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isfirstrun == 1:
		print("first time through")
		isfirstrun = 0
		load_from_file("firsttime=")
		print("firsttime = ", firsttime)
		if firsttime == "firsttime=1":
			print("HEY SETTINGS! YES IT WORKS!")
			%ScreenTransition.transition_to("res://options.tscn")
		elif firsttime == "firsttime=0":
			pass
	pass
