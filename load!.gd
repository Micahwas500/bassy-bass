extends Node2D
var isfirstrun = 1
const SAVE_PATH = "user://save_config_file.ini"
var save := ConfigFile.new()
var firsttime = save.load(SAVE_PATH)
# Called when the node enters the scene tree for the first time.
#OH I FOUND SOMETHING USEFUL FOR LATER! https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html!
func _ready() -> void:
	print("this is the first time value pre changing: ", firsttime)
	if firsttime != 1 or firsttime != 0:
		print("ohno!: No file")
	if firsttime != 1:
		firsttime = 1
		print("it wasnt 1")
		print("this is the first time value after changing: ", firsttime)
		save.set_value("savedinfo", "time", 1)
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
	pass
