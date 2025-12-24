extends Node2D


@onready var objects= get_children()


func shake_hanging_things_up():
	for eachObject in objects:
		print_debug("applied impulse", eachObject.name)
		eachObject.get_node('HangingBody').apply_impulse(Vector2(randf_range(-10,10),-500),Vector2(randf_range(-0.5,0.5),0),)
