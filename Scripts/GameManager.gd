extends Node

signal back_at_counter
## The Score and money Counter
var money = 0.0
var score = 0
## for the Game Customers and the Day Counter
var current_day = 1
var customer_per_day = 9
var customers_served = 0
var customers_remaining = 0

# spawning the customers and the total of customers
var spawn_count = 0
var total_customers = 0

var returning_from_kitchen = false

# the current order of the customer
var current_order = null
var completed_drink: String = ""

# nodes for the counter and the kitchen
var kitchen: Node = null
var counter: Node = null

#making the KTICEHN SCENE and GAME SCENE constantly running
const KITCHEN_SCENE: PackedScene = preload("res://Scene/kitchen.tscn")
const FREEZE_COUNTER_IN_KITCHEN := false

## Array of Drinks
var unlocked_drinks = [
	{
		"name": "Coffee",
		"image": preload("res://Assets/coffee.png"),
		"scene_path": "res://Scene/Coffee.tscn",
		"score": 3,
		"money": 5.6
	},
	{
		"name": "Latte",
		"image": preload("res://Assets/latte.png"),
		"scene_path": "res://Scene/Latte.tscn",
		"score": 2,
		"money": 4.8
	},
	{
		"name": "Tea",
		"image": preload("res://Assets/tea.png"),
		"scene_path": "res://Scene/Tea.tscn",
		"score": 1,
		"money": 3.5
	}
]
	
	

## Randomize to pick which drinks in the array 	
func _get_random_order():
	var random_index = randi() % unlocked_drinks.size()
	return unlocked_drinks[random_index]

# adding of new customers per day
func get_customer_per_day():
	return customer_per_day + (current_day - 1) * 3
	
# the counter where the player will see the customer taking their order
func to_counter() -> void:
	if kitchen == null:
		return
	kitchen.queue_free()
	kitchen = null
	counter.process_mode = Node.PROCESS_MODE_INHERIT
	counter.visible = true
	counter = null
	back_at_counter.emit()
	
func to_kitchen()  -> void:
	if kitchen != null:
		return
	counter = get_tree().current_scene
	counter.visible = false
	if FREEZE_COUNTER_IN_KITCHEN:
		counter.process_mode = Node.PROCESS_MODE_DISABLED
	kitchen = KITCHEN_SCENE.instantiate()
	add_child(kitchen)
	
func try_serve(order: Dictionary) -> bool:
	if completed_drink == "" or completed_drink != order["name"]:
		return false
	money += order["money"]
	score += order["score"]
	customers_served += 1
	completed_drink = ""
	return true
	
func get_drink(drink_name: String):
	for d in unlocked_drinks:
		if d["name"] == drink_name:
			return d
	return null
