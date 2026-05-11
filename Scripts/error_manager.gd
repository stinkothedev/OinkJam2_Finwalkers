extends Control

@onready var x_1: Sprite2D = $ErrorHolder1/Banana
@onready var x_2: Sprite2D = $ErrorHolder2/Banana2
@onready var x_3: Sprite2D = $ErrorHolder3/Banana3
@onready var cracks1: Sprite2D = $Cracks1
@onready var cracks2: Sprite2D = $Cracks2
@onready var crack_sound_player: AudioStreamPlayer2D = $CrackSoundPlayer


@onready var error_array: Array = [x_1, x_2, x_3]

var amount_of_errors = -1 #Always starts at -1 for array indexing

func _ready() -> void:
	print(error_array)
	Global.mistake_made.connect(made_an_error)
	
func made_an_error():
	crack_sound_player.play()
	amount_of_errors += 1
	error_array[amount_of_errors].visible = true
	
	match amount_of_errors:
		0:
			cracks1.visible = true
		1:
			cracks2.visible = true
		2:
			get_tree().change_scene_to_file("res://Scenes/GameOver.tscn")
			amount_of_errors = -1
