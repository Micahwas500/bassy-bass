extends Node2D
# var time
var score := 0

var notes = [
	[2, 7],
	[3,8],
	[3,5],
	[3,6],
	[3,4],
	[3,3],
	[4,9],
	[4,10]
]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# drawing the notes and stuff time!
func _draw() -> void:
	draw_string(ThemeDB.fallback_font, Vector2(60, 60), "Score: " + str(score))
	for i in 5:
		var start = Vector2(100 * i + 200, 0)
		var end = Vector2(100 * i + 200, 720)
		draw_line(start, end, Color.WHITE)
		if i < 4:
			var label_pos = Vector2(100 * (i+.5) + 200, 620 + 30)
			draw_string(ThemeDB.fallback_font, label_pos, str(i+1), HORIZONTAL_ALIGNMENT_CENTER)
	for i in 4:
		for note in notes[i]:
			var y = 620 + 100 * ($MusicPlayer.beat - note)
			var start = Vector2(100 * i + 200, y)
			var end = Vector2(100 * (i+1) + 200, y)
			draw_line(start, end, Color.DARK_SLATE_GRAY, 5)

# key inputs!
func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("1", ):
		_handle_lane_press(0)
	elif event.is_action_pressed("2"):
		_handle_lane_press(1)
	elif event.is_action_pressed("3"):
		_handle_lane_press(2)
	elif event.is_action_pressed("4"):
		_handle_lane_press(3)

func _handle_lane_press(lane: int) -> void:
	var lane_notes = notes[lane]
	if lane_notes.is_empty():
		return
	var note = lane_notes[0]
	if abs($MusicPlayer.beat - note) < 0.5:
		score += 1
		lane_notes.pop_front()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	queue_redraw()
	for i in 4:
		var lane = notes[i]
		while not lane.is_empty():
			var note = lane[0]
			if note < $MusicPlayer.beat - 0.5:
				lane.pop_front()
			else:
				break


# forgot thius was here
# im gonna add a (hopefully) easy todo list at the bottom just ignore
# add a todo list
