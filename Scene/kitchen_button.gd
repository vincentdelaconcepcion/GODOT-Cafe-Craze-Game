extends Button
@onready var kitchen_button = $"." 

func _ready():
	kitchen_button.pressed.connect(_on_kitchen_pressed)
	
	
func _on_kitchen_pressed():
	
	GameManager.to_kitchen()
	
	
	GameManager.returning_from_kitchen = false
	var tween = create_tween()
	tween.tween_property(self, "position:x", 1200, 0.5)
	await tween.finished
	GameManager._to_counter()
