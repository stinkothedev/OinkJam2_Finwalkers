extends Node

signal mistake_made

var current_mistakes: int = 0:
	set(value):
		current_mistakes = value
		mistake_made.emit()

var max_mistakes: int = 3


###############################################################################
### Fish Stuff ###

#, "abnormal_movements",
var easy_evil_traits : Array[String] = [ "human_limbs", "otherwordly_scales"]
var med_evil_traits : Array[String] = ["lovecraftian_essence", "abnormal_size"]
var hard_evil_traits : Array[String] = ["glitch", "infection", "unregistered_fish"]

var evil_traits : Array[Array] = [easy_evil_traits, med_evil_traits, hard_evil_traits]

var otherwordly_scales_content : Array[CompressedTexture2D] = [preload("res://Art/grungefish_1.png"), preload("res://Art/grungefish_2.png"), preload("res://Art/toyfish.png"), preload("res://Art/fishstick.png"), preload("res://Art/fortnitefish.png")]
var human_limbs_content : Array[CompressedTexture2D] = [preload("res://Art/humanear.png"), preload("res://Art/humaneye.png"), preload("res://Art/humanfoot.png"), preload("res://Art/humanhand.png")]
###abnormal movements
###lovecraftiant essence
###abnormal_size
###glitch
###infection
var unregistered_fish : Array[CompressedTexture2D] = []

var fish_list : Array[FishClass] = [
	preload("res://Fish Resources/Salmon.tres")
	
	
	
]
