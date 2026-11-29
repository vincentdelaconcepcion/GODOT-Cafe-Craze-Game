extends CanvasLayer

@onready var score_label = $Label
@onready var money_label = $Label2
@onready var customer_label = $Label3

func _process(_delta):
	score_label.text = "Score: " + str(GameManager.score)
	money_label.text = "Money: $" + str(GameManager.money)
	##customer_label.text = "Customers: " str(GameManager.total_customer())
