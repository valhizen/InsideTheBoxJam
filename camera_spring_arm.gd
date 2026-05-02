extends Node3D


@export var mouse_sensitivity : float = 0.005

@onready var camera_spring_arm: SpringArm3D = $CameraSpringArm

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotation.y -= event.relative.x * mouse_sensitivity
		rotation.y = wrapf(rotation.y , 0.0, TAU)
		rotation.x -= event.relative.y * mouse_sensitivity
		rotation.x = clamp(rotation.x , -PI/2, PI/4)
	
	if event.is_action_pressed("wheel_up"):
		camera_spring_arm.spring_length -= 1
		
	if event.is_action_pressed("wheel_down"):
		camera_spring_arm.spring_length += 1
		
	if event.is_action_pressed("toggle_mouse_capture"):
		if Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
