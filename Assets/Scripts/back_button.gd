extends Button

var current_area = GameManager.current_area
@export var backbutton : Control

func _on_pressed() -> void:
	#get_tree().change_scene_to_file("res://Assets/Scenes/Areas/area_5.tscn")
	#GameManager.current_area = 1
	#GameManager.load_area(current_area)
	backbutton.hide()
