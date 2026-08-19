extends Camera2D
class_name playercamera
@export var camera : Camera2D


func _ready() -> void:
	camera.enabled = false
	
func _enable_camera():
	camera.enabled = true
