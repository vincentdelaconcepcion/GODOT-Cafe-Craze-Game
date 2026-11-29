extends RigidBody2D

var dragging = false
var drag_offset = Vector2()

func _ready():
	add_to_group("Coffee_empty")
	input_pickable = true

func _input_event(_viewport, event, _shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			dragging = true
			freeze = true
			drag_offset = global_position - get_global_mouse_position()
		else:
			freeze = false
			dragging = false
			

func _process(_delta):
	if dragging:
		global_position = get_global_mouse_position() + drag_offset
