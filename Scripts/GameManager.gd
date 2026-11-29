extends Node

## The Score and money Counter
var money = 0.0
var score = 0
## for the Game Customers and the Day Counter
var current_day = 1
var customer_per_day = 9
var customers_served = 0
var customers_remaining = 0

var spawn_count = 0
var total_customers = 0

var returning_from_kitchen = false

var current_order = null
var completed_drink: String = ""
## Array of Drinks
var unlocked_drinks = [
	{
		"name": "Coffee",
		"image": preload("res://Assets/coffee.png"),
		"score": 3,
		"money": 5.6
	},
	{
		"name": "Latte",
		"image": preload("res://Assets/latte.png"),
		"score": 2,
		"money": 4.8
	},
	{
		"name": "Tea",
		"image": preload("res://Assets/tea.png"),
		"score": 1,
		"money": 3.5
	}
	
	
]
## Randomize to pick which drinks in the array 	
func _get_random_order():
	var random_index = randi() % unlocked_drinks.size()
	return unlocked_drinks[random_index]

func get_customer_per_day():
	return customer_per_day + (current_day - 1) * 3
	
func to_counter():
	get_tree().change_scene_to_file("res://Scene/game.tscn")
	
func to_kitchen():
	get_tree().change_scene_to_file("res://Scene/kitchen.tscn")
