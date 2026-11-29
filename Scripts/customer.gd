extends CharacterBody2D
@onready var sprite = $AnimatedSprite2D
@onready var recieve_zone = $Area2D
@onready var order_bubble = $OrderBubble
@onready var order_image = $OrderBubble/Sprite2D
@onready var order_label = $OrderBubble/Label

signal customer_done
var current_order = null



## the Customer appear and wait and orders their drinks
func _ready():
	sprite.play("Idle")
	print("Customer Entered!")
	recieve_zone.body_entered.connect(_on_coffee_recieved)
	

## function on the customer gave an order
func give_order():
	print("Customer is Ordered and is waiting")
	$"Customer Patience Bar/ProgressBar".visible = true
	current_order = GameManager._get_random_order()
	order_label.text = "I would like a " + current_order["name"] + " please!"
	order_image.texture = current_order["image"]
	order_image.scale = Vector2(0.2,0.2)
	sprite.play("Thinking")
	order_bubble.visible = true
	GameManager.current_order = current_order
	start_patient_timer()

## Customer Recieves their Coffee
func _on_coffee_recieved(body):
	if current_order == null:
		return
	if body == self:
		return
	if body.get_parent() == self:
		return
	print("Body: " + body.name)
	print("Order: "+ current_order["name"])
	if body.is_in_group(current_order["name"]):
		print("Order Recieved Congrats")
		
		timer_active = false
		body.queue_free()
		order_bubble.visible = false
		sprite.play("Happy")
		GameManager.score += current_order["score"]
		GameManager.money += current_order["money"]
		print("Score: "+ str(GameManager.score))
		print("Score: "+ str(GameManager.money))
		await get_tree().create_timer(1.0).timeout
		walk_out()
		
	else:
		print("Wrong Drink")
		
var walking = false
var walk_target = 0.0
var walk_speed = 300.0
var walk_done_callback = null

func walk_in():
	z_index = -1
	$"Customer Patience Bar/ProgressBar".visible = false
	print("walk in called")
	global_position.x = -300
	walk_target = 750.0
	walking = true
	walk_done_callback = func(): give_order()

func walk_out():
	walk_target = 1400.0
	walking = true
	walk_done_callback = func(): 
		customer_done.emit()
		queue_free()


var patience_time = 30.0
var current_patience = 30.0
var timer_active = false

func _process(delta):
	if walking:
		if global_position.x < walk_target:
			global_position.x += walk_speed * delta
		else:
			global_position.x < walk_target
			walking = false
			walk_done_callback.call()
			
	if timer_active:
		current_patience -= delta
		patience_bar.value = (current_patience / patience_time)* 100
		if current_patience <= patience_time * 0.5:
			
			patience_bar.modulate = Color.YELLOW
		if current_patience <= patience_time * 0.25:
			
			patience_bar.modulate = Color.RED
			
		if current_patience <= patience_time:
			print("customer is losing their patience")
		if current_patience <= patience_time:
			print("customer is about to leave and angry")

	if current_patience <= 0:
		timer_active = false
		customer_left_angry()

@onready var patience_bar =$"Customer Patience Bar/ProgressBar"
		
func start_patient_timer():
	current_patience =  patience_time
	patience_bar.value = 100
	patience_bar.modulate = Color.GREEN
	timer_active = true
	
func customer_left_angry():
	order_bubble.visible = false
	sprite.play("Angry")
	await get_tree().create_timer(1.5).timeout
	print("Customer got angry and left!")
	walk_out()
