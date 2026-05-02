
@tool
extends Node3D

@export var item_type = ""
@export var item_name = ""
@export var item_texture = Texture
@export var item_effect = ""


var is_player_in_range : bool = false

var scene_path : String = "res://inventory_item.tscn"

@onready var icon_sprite = $Sprite3D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not Engine.is_editor_hint():
		icon_sprite.texture = item_texture


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if  Engine.is_editor_hint():
		icon_sprite.texture = item_texture
	if is_player_in_range and Input.is_action_just_pressed("pick_up"):
		pick_up_item()
		
func pick_up_item():
	var item = {
		"quantity" : 1, 
		"item_type" : item_type,
		"item_name" : item_name,
		"item_texture" : item_texture,
		"item_effect" : item_effect,
		"scene_path" : scene_path
	}
	print("Picking up: ", item)
	print("Player node: ", Inventory_Manager.player_node)
	
	if Inventory_Manager.player_node:
		var result = Inventory_Manager.add_item(item)
		print("Add item result: ", result)
		print("Inventory after: ", Inventory_Manager.inventory)
		self.queue_free()
#func pick_up_item():
	#var item = {
		#"quantity" : 1, 
		#"item_type" : item_type,
		#"item_name" : item_name,
		#"item_texture" : item_texture,
		#"item_effect" : item_effect,
		#"scene_path" : scene_path
	#}
	#
	#if Inventory_Manager.player_node:
		#Inventory_Manager.add_item(item)
		#self.queue_free()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		is_player_in_range = true
		body.interact_ui.visible = true

			



func _on_area_3d_body_exited(body: Node3D) -> void:
		if body.is_in_group("Player"):
			is_player_in_range = false
			body.interact_ui.visible = false
