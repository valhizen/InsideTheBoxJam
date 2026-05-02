extends Control

@onready var item_icon: Sprite2D = $InnerBorder/ItemIcon
@onready var item_quantity: Label = $InnerBorder/ItemQuantity
@onready var item_use: Label = $Details/ItemUse
@onready var item_type: Label = $Details/ItemType
@onready var item_name: Label = $Details/ItemName
@onready var details: ColorRect = $Details
@onready var usage_pannel: ColorRect = $UsagePannel

var item = null

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_item_button_pressed() -> void:
	if item != null:
		usage_pannel.visible = !usage_pannel.visible
	pass # Replace with function body.


func _on_item_button_mouse_entered() -> void:
	if item != null:
		usage_pannel.visible = false
		details.visible = true


func _on_item_button_mouse_exited() -> void:
	details.visible = false

func set_empty():
	item_icon.texture = null
	item_quantity.text = ""
	
func set_item(new_item):
	item = new_item
	item_quantity.text = str(item["quantity"])
	item_icon.texture = new_item["item_texture"]
	item_type.text = str(item["item_type"])
