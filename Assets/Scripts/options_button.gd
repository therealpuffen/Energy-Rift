extends Button
var current_area = GameManager.current_area
@export var options_menu : Control


func _on_pressed() -> void:
	#get_tree().change_scene_to_file("res://Assets/Scenes/OptionsMenu.tscn")
	#GameManager.current_area = 4
	#GameManager.load_area(current_area)
	options_menu.show()
