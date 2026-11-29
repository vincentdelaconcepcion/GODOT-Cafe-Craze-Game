extends Button
@onready var kitchen_button = $"." 

func _ready():
	pressed.connect(_on_kitchen_pressed)
	
	
func _on_kitchen_pressed() -> void:
	GameManager.to_kitchen()
	
	
	
