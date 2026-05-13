extends Node

signal mistake_made

var current_mistakes: int = 0:
	set(value):
		current_mistakes = value
		mistake_made.emit()

var max_mistakes: int = 3

var current_depth: String

var sector_hor_bound = 2840 #This is the dimension of cam * 1.5 (specifically 1920 * 1.5), rounded down some
var sector_vert_bound = 1620 #This is total sector height / 2 to get the upper and lower bound of screen


###############################################################################
### Fish Stuff ###

#abnormal movement
#unregistered fish


var easy_evil_traits : Array[String] = [ "human_limbs", "otherwordly_scales"]
var med_evil_traits : Array[String] = ["lovecraftian_essence", "abnormal_size"]
var hard_evil_traits : Array[String] = ["glitch", "infection", "unregistered_fish"]

var evil_traits : Array[Array] = [easy_evil_traits, med_evil_traits, hard_evil_traits]

var otherwordly_scales_content : Array[CompressedTexture2D] = [preload("res://Art/grungefish_1.png"), preload("res://Art/grungefish_2.png"), preload("res://Art/toyfish.png"), preload("res://Art/fishstick.png"), preload("res://Art/fortnitefish.png")]
var human_limbs_content : Array[CompressedTexture2D] = [preload("res://Art/humanear.png"), preload("res://Art/humaneye.png"), preload("res://Art/humanfoot.png"), preload("res://Art/humanhand.png")]
var lovecraftian_essence_content = preload("res://Particles/LovecraftianParts.tscn")
var abnormal_size_content = [Vector2(2, 1), Vector2(0.5, 0.5)]
var glitch_content = preload("res://Materials/glitch_MAT.tres")
var infection_content = Color(0.518, 0.745, 0.165, 1.0)
var unregistered_fish : Array[CompressedTexture2D] = []

var fish_list : Array[FishClass] = [
	preload("res://Fish Resources/Salmon.tres"),
	preload("res://Fish Resources/Snailfish.tres"),
	preload("res://Fish Resources/Clownfish.tres"),
	preload("res://Fish Resources/Herring.tres"),
	preload("res://Fish Resources/HumpbackWhale.tres"),
	preload("res://Fish Resources/Nautilus.tres"),
	preload("res://Fish Resources/Sardine.tres"),
	preload("res://Fish Resources/Tilapia.tres"),
	preload("res://Fish Resources/bassozetus.tres"),
	preload("res://Fish Resources/polychaete_worm.tres"),
	preload("res://Fish Resources/coryphaenids_rudis.tres"),
	preload("res://Fish Resources/ilyophis.tres"),
	preload("res://Fish Resources/bathypterois.tres"),
	preload("res://Fish Resources/japanese_spider_crab.tres"),
	preload("res://Fish Resources/sea_cucumber.tres"),
	preload("res://Fish Resources/dumbo_octopus.tres"),
	preload("res://Fish Resources/rattail.tres"),
	preload("res://Fish Resources/viperfish.tres"),
	preload("res://Fish Resources/squid.tres"),
	preload("res://Fish Resources/hatchetfish.tres"),
	preload("res://Fish Resources/shrimp.tres"),
	preload("res://Fish Resources/seastar.tres"),
	preload("res://Fish Resources/pufferfish.tres"),
	preload("res://Fish Resources/deepseaspider.tres"),
	preload("res://Fish Resources/giantisopod.tres"),
	preload("res://Fish Resources/anglerfish.tres"),
	preload("res://Fish Resources/dragonfish.tres"),
	preload("res://Fish Resources/lizardfish.tres"),
	preload("res://Fish Resources/fangtooth.tres"),
	preload("res://Fish Resources/blobfish.tres"),
	preload("res://Fish Resources/octopus.tres"),
	preload("res://Fish Resources/tomopteris_worm.tres"),
	preload("res://Fish Resources/hogfish.tres"),
	preload("res://Fish Resources/Carp.tres"),
	preload("res://Fish Resources/Capelin.tres"),
	preload("res://Fish Resources/Pollock.tres"),
	preload("res://Fish Resources/Sea Horse.tres"),
	preload("res://Fish Resources/Turtle.tres"),
	preload("res://Fish Resources/Wahoo.tres"),
	preload("res://Fish Resources/Great White Shark.tres"),
	preload("res://Fish Resources/Blue Tang.tres"),
	preload("res://Fish Resources/Stingray.tres"),
	preload("res://Fish Resources/Sturgeon.tres"),
	preload("res://Fish Resources/Lobster.tres"),
	preload("res://Fish Resources/Crab.tres"),
	preload("res://Fish Resources/LanternFish.tres"),
	preload("res://Fish Resources/Vampire Squid.tres"),
	preload("res://Fish Resources/Gigantocypris.tres"),
	preload("res://Fish Resources/Swordfish.tres"),
	preload("res://Fish Resources/Wolf Eel.tres"),
	preload("res://Fish Resources/Catshark.tres")

]
