extends Control

@onready var fihctionary_button: Button = $FihctionaryButton
@onready var fihctionary_list: ScrollContainer = $FihctionaryScroll

@onready var finwalker_traits_button: Button = $FinwalkerTraitsButton
@onready var finwalker_traits_list: ScrollContainer = $FinwalkerTraitsList


func _on_fihctionary_button_pressed() -> void:
	fihctionary_list.visible = true
	finwalker_traits_list.visible = false


func _on_finwalker_traits_button_pressed() -> void:
	fihctionary_list.visible = false
	finwalker_traits_list.visible = true
