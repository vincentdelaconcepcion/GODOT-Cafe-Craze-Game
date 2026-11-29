extends Node2D

const SPAWN_POS := Vector2(574, 321)                 # middle, drink falls onto the table
const COUNTER_ZONE := Rect2(900, 200, 220, 300)      # drop area on the right

var current_item: Node2D = null


func _ready() -> void:
	# Visible drop zone
	var zone := ColorRect.new()
	zone.position = COUNTER_ZONE.position
	zone.size = COUNTER_ZONE.size
	zone.color = Color(1, 1, 1, 0.2)
	zone.mouse_filter = Control.MOUSE_FILTER_IGNORE   # don't block dragging
	add_child(zone)
	var zone_label := Label.new()
	zone_label.text = "Drop on\nCounter"
	zone.add_child(zone_label)

	# Menu
	var layer := CanvasLayer.new()
	layer.layer = 10
	add_child(layer)
	var box := VBoxContainer.new()
	box.position = Vector2(40, 40)
	layer.add_child(box)

	for drink in GameManager.unlocked_drinks:
		var b := Button.new()
		b.text = "Brew " + drink["name"]
		b.pressed.connect(_brew.bind(drink))
		box.add_child(b)

	var back := Button.new()
	back.text = "Back to counter"
	back.pressed.connect(GameManager.to_counter)
	box.add_child(back)


func _brew(drink: Dictionary) -> void:
	if current_item != null and is_instance_valid(current_item):
		return   # one drink on the table at a time
	if GameManager.completed_drink != "":
		return   # already carrying one

	var scene: PackedScene = load(drink["scene_path"])
	current_item = scene.instantiate()
	current_item.set_meta("drink_name", drink["name"])
	add_child(current_item)
	current_item.global_position = SPAWN_POS


func _input(event: InputEvent) -> void:
	# When the mouse is released, check if the drink is over the counter zone
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		if current_item != null and is_instance_valid(current_item) \
				and COUNTER_ZONE.has_point(current_item.global_position):
			GameManager.completed_drink = current_item.get_meta("drink_name")
			current_item.queue_free()
			current_item = null
			GameManager.to_counter()
