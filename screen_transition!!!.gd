extends ColorRect
@onready var anim = $AnimationPlayer
@onready var thescene = "res://main.tscn"
@onready var node = get_node("..")
var transitioncrashstopper = 1
var onlytimethisvariablewillcomeuphopefullythatswhyitsnameissolong = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play_backwards("Screen Fadeout")

# Transition 
# I WAS WRONG IT CAME UP 4 TIMES 
func transition_to(thescene) -> void:
	anim.play("Screen Fadeout")
	if "firsttime" in $"..":
		print($"..".firsttime)
		if $"..".firsttime == "firsttime=1":
			$"..".firsttime = "firsttime=0"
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
