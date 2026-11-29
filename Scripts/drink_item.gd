extends Sprite2D

signal dropped(item)

var drink_data: Dictionary = {}
var dragging := false
var drag_offset := Vector2.ZERO


func setup(data: Dictionary) -> void:
	drink_data = data
	texture = data["image"]
	z_index = 10
	# scale = Vector2(0.5, 0.5)   # uncomment if the image is too big


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			if get_rect().has_point(to_local(get_global_mouse_position())):
				dragging = true
				drag_offset = global_position - get_global_mouse_position()
				get_viewport().set_input_as_handled()
		elif dragging:
			dragging = false
			dropped.emit(self)
	elif event is InputEventMouseMotion and dragging:
		global_position = get_global_mouse_position() + drag_offset
