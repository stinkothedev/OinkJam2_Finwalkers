extends Control

@onready var x_1: TextureRect = $HBoxContainer/ColorRect/x_1
@onready var x_2: TextureRect = $HBoxContainer/ColorRect2/x_2
@onready var x_3: TextureRect = $HBoxContainer/ColorRect3/x_3


@onready var error_array: Array = [x_1, x_2, x_3]

var amount_of_errors = -1 #Always starts at -1 for array indexing

func _ready() -> void:
	print(error_array)
	Global.mistake_made.connect(made_an_error)
	
func made_an_error():
	amount_of_errors += 1
	error_array[amount_of_errors].visible = true
	
	print("Error UI updated")
