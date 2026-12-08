extends Node2D
var isfirstrun = 1
const SAVE_PATH = "user://save.ini"
var save := ConfigFile.new()
@export var firsttime = 1


# check variable!
func _ready() -> void:
	print("this is the first time value pre changing: ", firsttime)
	save.load(SAVE_PATH)
	for whichtime in save.get_sections():
		firsttime = save.get_value(whichtime, "firsttime")
	if firsttime != 1 or firsttime != 0:
		print("ohno!: No file")
	if firsttime != 1:
		firsttime = 1
		print("it wasnt 1")
		print("this is the first time value after changing: ", firsttime)
		save.set_value("save", "firsttime", 1)
		save.save(SAVE_PATH)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isfirstrun == 1:
		print("first time through")
		isfirstrun = 0
		save.load(SAVE_PATH)
		print(firsttime)
		if firsttime == 1:
			print("HEY SETTINGS! YES IT WORKS!")
			%ScreenTransition.transition_to("res://options.tscn")
		elif firsttime == 0:
			pass
	pass
