extends SpinBox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	value = $HSlider.value
	max_value = $HSlider.max_value
	$HSlider.value = value
	
	pass
