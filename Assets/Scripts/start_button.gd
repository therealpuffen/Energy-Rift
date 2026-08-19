extends Button
class_name startbutton
@export var button_click: AudioStreamPlayer2D
@export var mainmenu : Control

var current_area = GameManager.current_area

var player : PlayerController
var area_container : Node2D

func _on_pressed() -> void:
	button_click.play()
	await button_click.finished
	#get_tree().change_scene_to_file("res://Assets/Scenes/Areas/gameplay.tscn")
	mainmenu.hide()
	GameManager.load_area(current_area)
	
	

func _on_quit_button_pressed() -> void:
	get_tree().quit()
