extends Node
@export var game : Node2D
@export var Player : Node2D

var starting_area = 1
var current_area = 1
var area_path = "res://Assets/Scenes/Areas/"

var energy_cells = 0
var area_container : Node2D
var player : PlayerController
var pcamera : playercamera
var manual

func _ready() -> void:
	area_container = get_tree().get_first_node_in_group("area_container")
	player = get_tree().get_first_node_in_group("player")
	pcamera = get_tree().get_first_node_in_group("cameras")
	#load_area(current_area)
	

func next_area():
	if current_area >= 3:
		current_area += 1
		load_area(current_area)
	else:
		current_area = 5
		load_area(current_area)
		
	# Go to startmenu if there is no more areas to move to.
	#if current_area >=3:
		#get_tree().change_scene_to_file("res://Assets/Scenes/Areas/area_1.tscn")

func load_area(area_number):
	# Check the new scene path
	var full_path = area_path + "area_" + str(current_area) + ".tscn"
	#get_tree().change_scene_to_file(full_path)
	#print("player has moved to area" + str(current_area))
	var scene = load(full_path) as PackedScene
	if !scene:
		return
	
	# Removing the previus scene
	for child in area_container.get_children():
		child.queue_free()
		await child.tree_exited
		
	# Setting up the new scene
	var instance = scene.instantiate()
	area_container.add_child(instance)
	reset_energy_cells()
	
	
	var player_start_position = get_tree().get_first_node_in_group("player_start_position") as Node2D
	player.teleport_to_location(player_start_position.position)

	var camera = get_tree().get_first_node_in_group("cameras") as Camera2D
	pcamera._enable_camera()

func add_energy_cell():
	energy_cells +=1
	if energy_cells >= 4:
		var portal = get_tree().get_first_node_in_group("portals") as Portal
		portal.open()

func reset_energy_cells():
	energy_cells = 0
