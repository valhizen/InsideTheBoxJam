extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var direction: Vector3
var visual_direction: Vector3  # holds last known direction, never zeroes out

@onready var interact_ui : CanvasLayer = $InteractUI
@onready var inventory_ui = $InventoryUi2
@onready var spring_arm_pivot: Node3D = $SpringArmPivot
@onready var camera_3d: Camera3D = $SpringArmPivot/CameraSpringArm/Camera3D
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var mesh_root: Node3D = $Armature

func _ready() -> void:
	Inventory_Manager.set_player_refrence(self)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("left", "right", "forward", "backward")
	var cam_yaw := spring_arm_pivot.global_rotation.y

	direction = Vector3(input_dir.x, 0, input_dir.y).normalized()
	direction = direction.rotated(Vector3.UP, cam_yaw)

	if direction.length() > 0.01:
		visual_direction = direction  # only update when actually moving
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		play_animation("mixamo_com_001")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		play_animation("mixamo_com_002")

	# always rotate toward last known direction, never snaps back
	if visual_direction.length() > 0.01:
		look_toward(visual_direction, delta)

	move_and_slide()

#func play_animation(anim_name: String) -> void:
	#if anim_player.current_animation != anim_name:
		#anim_player.play(anim_name)
func play_animation(anim_name: String) -> void:
	if anim_player.current_animation != anim_name:
		anim_player.play(anim_name, -1, 1.0, false)  # 0.2s blend
func look_toward(dir: Vector3, delta: float) -> void:
	var target_angle := atan2(dir.x, dir.z)
	mesh_root.rotation.y = lerp_angle(mesh_root.rotation.y, target_angle, delta * 10.0)

func look_at_position(target_pos: Vector3, delta: float) -> void:
	var dir := (target_pos - global_position)
	dir.y = 0.0
	if dir.length() > 0.01:
		look_toward(dir.normalized(), delta)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("inventory_action"):
		inventory_ui.visible = !inventory_ui.visible
		get_tree().paused = !get_tree().paused
