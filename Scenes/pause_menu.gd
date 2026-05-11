extends Control

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("pause"):
		self.visible = !self.visible
