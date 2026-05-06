extends Node
class_name ButtonFlavor

@export var ease_type: Tween.EaseType = Tween.EaseType.EASE_OUT
@export var trans_type: Tween.TransitionType = Tween.TransitionType.TRANS_EXPO
@export var anim_duration: float = 0.1
@export var scale_amount: Vector2 = Vector2(1.2, 1.2)
@export var rotation_amount: float = 2.0
@export var button_highlight_shader: ShaderMaterial = preload("res://Materials/button_highlight_MAT.tres")

@onready var button = get_parent()
var button_sprite: Sprite2D

var tween : Tween

func _ready() -> void:
	button.mouse_entered.connect(_mouse_hovered.bind(true))
	button.mouse_exited.connect(_mouse_hovered.bind(false))
	
	var button_children = button.get_children()
	for child in button_children:
		if child is Sprite2D:
			button_sprite = child
			return
	
func _mouse_hovered(hovered: bool):
	reset_tween()
	tween.tween_property(button, "scale", scale_amount if hovered else Vector2.ONE, anim_duration)
	tween.tween_property(button, "rotation_degrees", rotation_amount * [-1, 1].pick_random() if hovered else 0.0, anim_duration)
	if hovered:
		button_sprite.material = button_highlight_shader 
	else: 
		button_sprite.material = null

func reset_tween():
	if tween:
		tween.kill()
	tween = create_tween().set_ease(ease_type).set_trans(trans_type).set_parallel(true)
