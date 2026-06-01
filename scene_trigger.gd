class_name Scene_Trigger extends Area2D

@export var connected_scene: String #name of scene to change to level_2
var scene_folder = "res://scenes/"
func _on_body_entered(body: Node2D) -> void:
	print("Collision")
	var full_path = scene_folder + connected_scene + ".tscn"
	var scene_tree = get_tree()
	scene_tree.change_scene_to_file(full_path)
	pass # Replace with function body.
