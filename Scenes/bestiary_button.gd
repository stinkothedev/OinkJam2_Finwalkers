extends Button

@onready var list: Control = $"../../BestiaryScrollingList"

func _on_pressed() -> void:
	list.visible = !list.visible
