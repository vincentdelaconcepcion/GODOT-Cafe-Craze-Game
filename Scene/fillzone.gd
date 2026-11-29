extends Area2D
@onready var coffee_empty = preload("res://Scene/coffee_empty.tscn")

func _on_ready():
	$CoffeeFillCooldown.wait_time = 10.0
	$CoffeeFillCooldown.one_shot = true
	$CoffeeFillCooldown.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	for cup in get_overlapping_bodies():
		if cup.is_in_group("Coffee_empty"):
			cup.fill(delta)


func _on_coffee_fill_cooldown_timeout() -> void:
	print("Coffee is Done!")
