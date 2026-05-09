extends Node2D



func _ready() -> void:
	

	
	get_viewport().physics_object_picking_sort = true #Sorts objects by z-index/tree order
	get_viewport().physics_object_picking_first_only = true #Only top object receives input
