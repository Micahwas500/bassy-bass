extends AnimatedSprite2D
@onready var transition = %ScreenTransition
var hover = 0 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _on_area_input(_viewport, event, _shape_idx):
	
		transition.transition_to("res://main.tscn")
func mouse_shape_entered(shape_idx: int):
	var hover = 1
func mouse_shape_exited():
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if hover == 1:
		rotate(0.0523599)
