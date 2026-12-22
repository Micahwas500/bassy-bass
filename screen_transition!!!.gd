extends ColorRect
@onready var anim = $AnimationPlayer
@onready var thescene = "res://main.tscn"
@onready var node = get_node("..")
var firsttime = "Firsttime=0"
var transitioncrashstopper = 1
var onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong = 0
var eof_reached = 0
var line_number = 0
var current_line_data = ""
var SAVE_PATH = "user://save.ini"
var info = "this is a sample line, if this shows up, worry"
var file = FileAccess.open(SAVE_PATH, FileAccess.READ)
var where_is = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play_backwards("Screen Fadeout")

# Transition 
# I WAS WRONG IT CAME UP 4 TIMES 
func transition_to(thescene) -> void:
	anim.play("Screen Fadeout")
	await anim.animation_finished
	get_tree().change_scene_to_file(thescene)
	anim.play_backwards("Screen Fadeout")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# SAVE STUFF (idk maen it just doesnt like calling functions from another script)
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
		var what_is_it = 1
		while not what_is_it == "" or file.eof_reached():
			what_is_it = file.get_8()
		return what_is_it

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
