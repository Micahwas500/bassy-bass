extends Node2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var info = "1"
var where_is = 0
var firsttime = 1
var current_line_data
var eof_reached = false

# check variable!
func _ready() -> void:
	var uhhidkname = %"SaveFile".uhhidkname
	if uhhidkname == 0:
		print("this should be 1: ", firsttime)
		print("Load called load")
		%"SaveFile".load_from_file("Firsttime=")
		print("this is what firsttime is ", firsttime)
		if not FileAccess.file_exists(SAVE_PATH):
			print("ohno!: No file")
		elif firsttime != 0:
			firsttime = 1
			print("it wasnt 1")
			print("this is the first time value after changing: ", firsttime)
			%"SaveFile".uhhidkname = 1 
	else:
		print("crash should stop now!")

# all frames but only actually RUNS once. works shockingly well
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isfirstrun == 1:
		print("first time through")
		isfirstrun = 0
		print("load called load")
		firsttime = %"SaveFile".load_from_file("Firsttime=")
		print("firsttime = ", firsttime)
		if not firsttime == 0:
			print("HEY SETTINGS! YES IT WORKS!")
			%ScreenTransition.transition_to("res://options.tscn")
		elif firsttime == 0:
			isfirstrun = 0
			pass
	pass
