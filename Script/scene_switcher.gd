extends Node2D

@onready var scene1 = load("res://scene/upDown.tscn")
@onready var scene2 = load("res://scene/upDown2.tscn")
@onready var scene3 = load("res://scene/upDown3.tscn")
@onready var scene4 = load("res://scene/upDown4.tscn")
@onready var scene5 = load("res://scene/upDown5.tscn")
@onready var scene6 = load("res://scene/upDown6.tscn")
@onready var scene7 = load("res://scene/upDown7.tscn")

@onready var sceneList = [scene1, scene2, scene3, scene4, scene5, scene6, scene7]
@onready var blinds =  get_node('ColorRect')
@onready var pageTurn = get_node('pageTurn')
var currentSceneIndex = 0
var blockViewColor = '000000'
var showViewColor = '00000000'

func _ready() -> void:
	var tween =  create_tween()
	pageTurn.play()
	tween.tween_property(blinds,'color',Color(showViewColor),2.0)
	var scene = sceneList[currentSceneIndex].instantiate()
	get_node('Screen').add_child(scene)

func switchScene():
	currentSceneIndex+=1
	
	if currentSceneIndex<sceneList.size():
		var tween =  create_tween()
		pageTurn.play()
		tween.tween_property(blinds,'color',Color(blockViewColor),0.5)
		for child in get_node('Screen').get_children():
			child.queue_free()
		tween.tween_property(blinds,'color',Color(showViewColor),0.2)
		var scene = sceneList[currentSceneIndex].instantiate()
		get_node('Screen').add_child(scene)





func _on_timer_timeout() -> void:
	print_debug("scene switch")
	switchScene()
	pass # Replace with function body.
