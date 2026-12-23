extends Node
const SAVE_PATH = "user://save.ini"
var info = "1"
var where_is = 0
var firsttime = 1
var current_line_data
var eof_reached = false
var uhhidkname = 0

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
	# ok nope it did NOT fix
	# current issue is that its exploding for no reason
func find_line_number(string):
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file.get_position() != 0:
		print("shouldnt be 0 ", file.get_position())
		file.seek(0)
	else:
		print("should be zero ", file.get_position())
	var wholesave = file.get_as_text()
	print("position gotten: ", wholesave.find(string))
	print("this is wholesave ", wholesave)
	if wholesave.find(string) != -1:
		return wholesave.find(string)
	else:
		print('no string within apparently because value was', wholesave.find(string))
		file.seek(0)
		var where_is_it = 0
		var location_in_file = 0 
		if FileAccess.file_exists(SAVE_PATH) == true:
			file.seek(0)
			location_in_file = file.get_length()
			print(location_in_file)
			return location_in_file
		else:
			print("it exploded, most likely missing file")
			print('blame this "very good" file thing, there should be a template somewhere, if not ask me.')

func save_to_file(content):
	var location = find_line_number("Firsttime=")
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file.get_position() != 0:
		file.seek(0)
	file = FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file.get_position() != 0:
		file.seek(0)
	print("save!")
	print("save position in file: ", location)
	file.seek(location)
	file.store_line(content)
	file.flush()

func load_from_file(whatitwants):
	var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
	if FileAccess.file_exists(SAVE_PATH):
		print("just in case. moving to 0")
		file.seek(0)
		where_is = 0
		print("YO IT EXISTS!!!!!!!!!!")
		where_is = find_line_number(whatitwants)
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




# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("hi it's the save_thing.gd")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
