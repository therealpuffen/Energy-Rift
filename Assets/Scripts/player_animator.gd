extends Node2D

@export var player_controller : PlayerController
@export var animation_player : AnimationPlayer
@export var sprite : Sprite2D

func _process(_delta: float) -> void:
	# Flip character sprite
	if player_controller.direction == 1:
		sprite.flip_h = false
	elif player_controller.direction == -1:
		sprite.flip_h = true
	# Play movment animation
	if abs(player_controller.velocity.x) > 0.0:
		animation_player.play("move")
	else:
		animation_player.play("idle")
	# Play jump and fall animation depending on y velocity
	# Less then, negative is up
	if player_controller.velocity.y < 0.0:
		animation_player.play("jump")
	# Greater then, positive is down
	elif player_controller.velocity.y > 0.0: 
		animation_player.play("fall")
