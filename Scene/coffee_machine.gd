extends Node2D
@onready var coffee_scene = preload("res://Scene/Coffee.tscn")
@onready var coffee_dropoff = $EmptyCoffee_Dropoff
@onready var empty_coffee =  preload("res://Scene/coffee_empty.tscn")

@onready var coffeemachine_timer =  $Timer
@onready var startmachine = $Start

var is_filling: bool = false

##func _adding(position:Vector2, scene = self):
	##var coffee_scene =   $Button.pressed.load("res://Assets/coffee.png")
	#var coffee_position = coffee_scene.Vector2(32, 320)
	#var spawn_coffee = coffee_position.instantiate()
	#scene.get_tree().root.add_child.call_deferred(spawn_coffee)
##func _on_button_pressed():

func _ready():
	pass
	

func _on_button_pressed():
	if is_filling:
		print("The Machine is active...")
		
	

	
	
func _check_coffeedropoff():
	for thing in coffee_dropoff.get_overlapping_bodies() + coffee_dropoff.get_overlapping_areas():
		if thing.is_in_group("empty_coffee"):
			return thing
		return null
	
