extends Node

var score = 0

@onready var score_label = $ScoreLabel

func add_point():
	score += 1
	score_label.text = "You collected " + str(score) + " coins."
	

var inventory = []

@onready var inventory_label = $"../CanvasLayer/InventoryLabel"

func add_to_inventory(item_name):
	inventory.append(item_name)
	inventory_label.text = "Inventory: " + ", ".join(inventory)


func _ready() -> void:
	globalGameManager.register_ui(score_label, inventory_label)
	
	
