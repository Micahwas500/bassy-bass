extends Node2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var info = "1"
var where_is = 0
var firsttime = 1
var current_line_data
var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
var eof_reached = false

# comments are messages if i get bored enough
#  HIDE THESE COMMENTS IF YOURE LOOKING AT THIS CODE FOR CODE
# wow i was never figuring this out, thanks godot docs!
	# i hope this absolute bullshit im cooking up will work
	# it is SO close
	# writing works but not reading, very good, but i need it to WORK
	# literally ALMOST there plss work
	# YES I DID IT YES YUES YES YES WHY WAS THAT SO HARD 
	# and it broke itself, we love godot randomly breaking :) if you wanna see look at 12/21 and youll get the issue (unless it fixes itself)
		# actually ima test that 1s
		# restarting didnt fix it
		# good to note, NEVER copy code ig >:(
		# idea is that i somehow messed the code/variables up at some point
	# well im gonna take a break now 
	# kinda need it, ig im using these as messages now!
	# just looked through documentation, what do you means theres a thing called var.to_int()???????????
		# ill add that after i fix the bug right now (that shouldnt exist?????????????)
			# wow that was the fix lol
	# keeps returning the same value that doesnt exist
	# fix was literally just parsing idk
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
		if FileAccess.file_exists(SAVE_PATH) == true:
			while not file.get_8() == "" or file.eof_reached():
				where_is_it = file.get_8()
			return where_is_it
		else:
			print("it exploded, most likely missing file")
func save_to_file(content):
	var location = find_line_number("Firsttime=", file)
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
		if where_is != 0:
			file.seek(where_is)
			print("this is at positon ", where_is)
			info = file.get_line()
			print("pre parsing out number: ", info)
			var parsedinfo = info.to_int()
			print("parsed! ", parsedinfo)
			return parsedinfo
	else:
		print("no file (load from file error)")
		return 


# check variable!
func _ready() -> void:
	print("this should be 1: ", firsttime)
	firsttime = load_from_file("Firsttime=")
	print("this is info ", info)
	if not file.file_exists(SAVE_PATH):
		print("ohno!: No file")
		if firsttime != 0:
			firsttime = 1
			print("it wasnt 1")
			save_to_file("Firsttime=1")
			print("this is the first time value after changing: ", firsttime)

# all frames but only actually RUNS once. works shockingly well
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isfirstrun == 1:
		print("first time through")
		isfirstrun = 0
		firsttime = load_from_file("Firsttime=")
		print("firsttime = ", firsttime)
		if not firsttime == 0:
			print("HEY SETTINGS! YES IT WORKS!")
			%ScreenTransition.transition_to("res://options.tscn")
		elif firsttime == 0:
			isfirstrun = 0
			pass
	pass
