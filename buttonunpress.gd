extends Button


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var button = Button.new()
	button.pressed.connect(_button_pressed)
	add_child(button)
	pass # Replace with function body.

func _button_pressed():
	print("unpressed")

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if button_pressed == true:
		%screen_transition
	pass
