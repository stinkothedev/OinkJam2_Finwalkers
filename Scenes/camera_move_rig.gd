extends Node2D

var direction
var camera_speed = 10
var vert_bound = 1920
var hor_bound = 1080


func _process(delta: float) -> void:
	var direction = Vector2(Input.get_axis("cam_left", "cam_right"), Input.get_axis("cam_up", "cam_down"))
	position += direction * camera_speed
	position.x = clamp(position.x, -vert_bound, vert_bound)
	position.y = clamp(position.y, -hor_bound, hor_bound)
