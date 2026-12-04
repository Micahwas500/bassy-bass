extends Node2D
var firsttime = 0
var timefirstdir = "user://conf.config"
var isfirstrun = 1
var conf := ConfigFile.new()
# Called when the node enters the scene tree for the first time.
#OH I FOUND SOMETHING USEFUL FOR LATER! https://docs.godotengine.org/en/stable/tutorials/io/saving_games.html!
func _ready() -> void:
	var firsttime = conf.load(timefirstdir)
	print("this is the first time value pre changing: ", firsttime)
	if firsttime != 1 or firsttime != 0:
		print("ohno!: No file")
	if firsttime != 1:
		firsttime = 1
		print("it wasnt 1")
		print("this is the first time value after changing: ", firsttime)
		conf.set_value("savedinfo", "time", 1)
		conf.save(timefirstdir)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if isfirstrun == 1:
		print("first time through")
		isfirstrun = 0
		conf.load(timefirstdir)
		print(firsttime)
	if firsttime == 1:
		print("HEY SETTINGS!")
	pass
