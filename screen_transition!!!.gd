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
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play_backwards("Screen Fadeout")

# Transition 
# I WAS WRONG IT CAME UP 4 TIMES 
func transition_to(thescene) -> void:
	anim.play("Screen Fadeout")
	if firsttime == "Firsttime=1":
		print($"..".firsttime)
		if firsttime == "Firsttime=1":
			firsttime = "Firsttime=0"
			print("transition changed firsttime to ", $"..".firsttime)
			$"..".save_to_file("Firsttime=0")
			transitioncrashstopper = 1
			onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong = 1
			get_tree().change_scene_to_file(thescene)
			print("firsttimemove!")
		else:
			print("failed firsttime (potentially bad")
	await anim.animation_finished
	if onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong == 0:
		get_tree().change_scene_to_file(thescene)
		anim.play_backwards("Screen Fadeout")
	elif onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong == 1:
		onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong = 0

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# SAVE STUFF (idk maen it just doesnt like calling functions from another script)
func find_line_number(string, file):
	var not_done = 0
	if file.get_position() != 0:
		file.seek(0)
	while not file.eof_reached() and not eof_reached == true:
		line_number += 1 
		print("you are on line:", line_number)
		current_line_data = file.get_line()
		if current_line_data == string or current_line_data == "":
			eof_reached = true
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
		if file.get_position() != 0:
			file.seek(0)
		print("YO IT EXISTS!!!!!!!!!!")
		find_line_number(whatitwants, file)
		print("line number before changing ",line_number)
		while line_number >= 1:
			line_number -= 1
			print("this is going through line ", line_number)
			var current_line_text = file.get_line()
			print(current_line_text)
			info = current_line_text
	else:
		print("no file (load from file error)")
		return
	return info
