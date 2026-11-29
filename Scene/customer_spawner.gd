extends Node2D

var customer_scene = preload("res://Scene/customer.tscn")
var spawn_point = Vector2(-300, 340)

var total_customers = 0
var spawn_count = 0
var active_customer = null

const TABLE_SPOT := Vector2(574, 480)
const SERVE_DISTANCE := 220.0

var held_drink: Node2D = null


func _ready():
	# The Kitchen button is handled by kitchen_button.gd, and game.tscn is no
	# longer destroyed when you go to the kitchen, so nothing needs saving here.
	GameManager.back_at_counter.connect(_on_back_at_counter)
	total_customers = GameManager.total_customers
	spawn_count = GameManager.spawn_count
	
	

	if total_customers == 0:
		total_customers = GameManager.get_customer_per_day()
		GameManager.total_customers = total_customers

	GameManager.customers_remaining = total_customers - spawn_count

	# Optional: a "GiveDrinkButton" (Button) added to game.tscn
	var give_button = get_node_or_null("../GiveDrinkButton")
	if give_button:
		give_button.pressed.connect(_on_give_drink_pressed)

	spawn_next_customer()


func spawn_next_customer():
	if active_customer != null and is_instance_valid(active_customer):
		return

	active_customer = null
	if spawn_count >= total_customers:
		day_complete()
		return

	active_customer = customer_scene.instantiate()
	add_child(active_customer)
	active_customer.global_position = spawn_point
	active_customer.walk_in()
	active_customer.customer_done.connect(_on_customer_done)

	spawn_count += 1
	GameManager.spawn_count = spawn_count
	GameManager.customers_remaining = total_customers - spawn_count


func _on_customer_done():
	active_customer = null
	await get_tree().create_timer(1.5).timeout
	spawn_next_customer()


func _on_give_drink_pressed():
	if active_customer != null and is_instance_valid(active_customer):
		if active_customer.has_method("give_drink"):
			active_customer.give_drink()


func day_complete():
	print("day completed!")
	
func _on_back_at_counter() -> void:
	if GameManager.completed_drink == "":
		return
	if held_drink != null and is_instance_valid(held_drink):
		return   # the drink is already on the counter
	var data = GameManager.get_drink(GameManager.completed_drink)
	if data == null:
		return
		
	var scene: PackedScene = load(data["scene_path"])
	held_drink = scene.instantiate()
	get_parent().add_child(held_drink)
	held_drink.global_position = TABLE_SPOT


	
func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		_check_serve()


func _check_serve() -> void:
	if held_drink == null or not is_instance_valid(held_drink):
		return
	if active_customer == null or not is_instance_valid(active_customer):
		return
	if held_drink.global_position.distance_to(active_customer.global_position) > SERVE_DISTANCE:
		return
	if GameManager.current_order != null and GameManager.try_serve(GameManager.current_order):
		held_drink.queue_free()
		held_drink = null
		GameManager.current_order = null
		print("Served!")   # customer should leave here (needs customer.gd)


func _on_drink_dropped(item) -> void:
	var near_customer = active_customer != null \
		and is_instance_valid(active_customer) \
		and item.global_position.distance_to(active_customer.global_position) < SERVE_DISTANCE

	if near_customer and GameManager.current_order != null \
			and GameManager.try_serve(GameManager.current_order):
		item.queue_free()
		GameManager.current_order = null
		print("Served!")   # customer should leave here (needs customer.gd)
	else:
		item.global_position = TABLE_SPOT   # wrong drink or not near: snap back
