extends Node2D

var customer_scene = preload("res://Scene/customer.tscn")
var spawn_point = Vector2(-300,340)

var total_customers = 0
var spawn_count = 0
var active_customer = null

func _on_kitchen_pressed():
	save_to_manager()
	GameManager.to_kitchen()

func _ready():
	
	$"../KitchenButton".pressed.connect(_on_kitchen_pressed)
	total_customers = GameManager.total_customers
	spawn_count = GameManager.spawn_count
	GameManager.returning_from_kitchen = false
	if GameManager.total_customers == 0:
		total_customers = GameManager.get_customer_per_day()
		GameManager.total_customers = total_customers
	else:
		total_customers =GameManager.get_customer_per_day()
		total_customers = GameManager.total_customers
		spawn_count = GameManager.spawn_count
	
	GameManager.customers_remaining = total_customers - spawn_count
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
	

func _on_customer_done():
	active_customer = null
	await get_tree().create_timer(1.5).timeout
	spawn_next_customer()

func day_complete():
	print("day completed!")

func save_to_manager():
	GameManager.spawn_count = spawn_count
	GameManager.total_customers = total_customers
	GameManager.customers_remaining = total_customers - spawn_count
	
