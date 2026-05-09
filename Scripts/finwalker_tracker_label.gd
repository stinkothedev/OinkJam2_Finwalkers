extends Label

@onready var fish_spawner = get_tree().get_first_node_in_group("FishSpawner")

func _process(delta: float) -> void:
	text = "Finwalkers left: " + str(fish_spawner.current_evil_fish)
