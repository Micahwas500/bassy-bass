extends Node2D
var firsttime = 0
var timefirstdir = "user://conf.ini"
var isfirstrun = 1
var conf := ConfigFile.new()
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var firsttime = conf.load(timefirstdir)
	print("this is the first time value pre changing: ", firsttime)
	if firsttime == 7:
		firsttime = 1
		print("this is the first time value after changing: ", firsttime)
		conf.set_value("0", "0", 1)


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
