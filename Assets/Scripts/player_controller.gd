extends CharacterBody2D
class_name PlayerController


@export var SPEED = 100.0
@export var JUMP_VELOCITY = -250.0
var direction = 0

var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")


func _input(event):
		# Handle jump.
	if event.is_action_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	# Handle jump down
	if event.is_action_pressed("move_down"):
		set_collision_mask_value(10, false)
	else:
		set_collision_mask_value(10, true)

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	direction = Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	move_and_slide()


func teleport_to_location(new_location):
	position = new_location
