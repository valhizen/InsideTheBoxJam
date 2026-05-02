extends Node

var inventory = []

signal inventory_update

var player_node : Node = null
@onready var inventory_slot_scene = preload("res://inventory_slot.tscn")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print("Inventory Manager ready, size: ", inventory.size())
	inventory.resize(10)
	print("Inventory Manager ready, size: ", inventory.size())



# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

		
#func add_item(item):
	#print("Add Item Function Called")
	#for i in range(inventory.size()):
		#if inventory[i]["item_type"] == item["item_type"] and inventory[i]["item_effect"] == item["item_effect"]:
		##if inventory[i] != null and inventory[i]["type"] == item["type"] and inventory[i]["effect"] == item["effect"]:
			#inventory[i]["quantity"] += item["quantity"]  # stack
			#inventory_update.emit()
			#print("Item stacked", inventory)
			#return true
		#elif inventory[i] == null:
			#inventory[i] = item  #
			#inventory_update.emit()
			#print("Item added", inventory)
			#return true
	#return false
	
func add_item(item):
	for i in range(inventory.size()):
		if inventory[i] == null:
			inventory[i] = item
			inventory_update.emit()
			return true
		elif inventory[i]["item_type"] == item["item_type"] and inventory[i]["item_effect"] == item["item_effect"]:
			inventory[i]["quantity"] += item["quantity"]
			inventory_update.emit()
			return true
	return false
	
func remove_item():
	inventory_update.emit()
	
func set_player_refrence(player):
	player_node = player
	
	
