extends AudioStreamPlayer
@export var bpm = 162


# time for the yard of vars
var beat := 0.0
# guess we kill ready here lol
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	beat = get_playback_position() * bpm/60
