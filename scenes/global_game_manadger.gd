extends Node

var score: int = 0
var inventory: Array[String] = []

var score_label: Label = null
var inventory_label: Label = null


func register_ui(new_score_label: Label, new_inventory_label: Label) -> void:
	score_label = new_score_label
	inventory_label = new_inventory_label
	update_ui()


func add_point() -> void:
	score += 1
	update_ui()


func add_to_inventory(item_name: String) -> void:
	inventory.append(item_name)
	update_ui()


func update_ui() -> void:
	if score_label:
		score_label.text = "You collected " + str(score) + " coins."

	if inventory_label:
		inventory_label.text = "Inventory: " + ", ".join(inventory)
