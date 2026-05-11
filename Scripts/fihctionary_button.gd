extends Area2D

@onready var list: Control = $"../../FictionaryScrollingList"
	


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT) and (event.pressed):
		list.visible = !list.visible
