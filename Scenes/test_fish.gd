extends Area2D

@onready var error_manager: Control = $"../../PlayerCam/ErrorManager"

@export var am_i_evil = true
var random_vert_val: float
var random_hor_val: float


func _ready() -> void:
	random_vert_val = randf_range(-1, 1)
	random_hor_val = randf_range(-1, 1)
	
	if am_i_evil == true:
		modulate = Color(1.0, 0.0, 0.0, 1.0)

func _process(delta: float) -> void:
	position.y += random_vert_val
	position.x += random_hor_val
	


func _on_area_entered(area: Area2D) -> void:
	if area.is_in_group("TopColl") or area.is_in_group("BottomColl"):
		random_vert_val = -random_vert_val
	elif area.is_in_group("LeftColl") or area.is_in_group("RightColl"):
		random_hor_val = -random_hor_val


func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if Input.is_action_just_pressed("click"):
		queue_free()
		
		if am_i_evil == false:
			error_manager.made_an_error()
