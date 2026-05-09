extends Button

func _on_pressed() -> void:
	Global.current_depth = "abyss"
	get_tree().change_scene_to_file("res://Scenes/AbyssEnvironment.tscn")
