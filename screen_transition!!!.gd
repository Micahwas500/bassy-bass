extends ColorRect
@onready var anim = $AnimationPlayer
@onready var thescene = "res://main.tscn"
@onready var node = get_node("..")
var firsttime = 0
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
	# time to test if that's true
