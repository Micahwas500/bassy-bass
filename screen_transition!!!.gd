extends ColorRect
@onready var anim = $AnimationPlayer
@onready var thescene = "res://main.tscn"
var firsttime
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	anim.play_backwards("Screen Fadeout")

# Transition 
func transition_to(thescene) -> void:
	anim.play("Screen Fadeout")
	if anim.is_playing():
		if firsttime == 1:
			get_tree().change_scene_to_file(thescene)
			print("firsttimemove!")
	await anim.animation_finished 
	get_tree().change_scene_to_file(thescene)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
