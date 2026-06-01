extends Area2D


@export var item_name: String = "Tadeja"

@onready var game_manager = %GameManager

func _on_body_entered(body):
	if body is CharacterBody2D:
		game_manager.add_to_inventory(item_name)
		queue_free()
