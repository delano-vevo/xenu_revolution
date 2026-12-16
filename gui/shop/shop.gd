class_name Shop
extends Control
## The controller for the Thetan shop

## Signals
signal shop_closed

## Child nodes
@export var item_container: GridContainer

## Input handler for closing the shop
func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("shop_closed")):
		get_tree().paused = false
		shop_closed.emit()

## Signalled when a purchase is made
func _on_purchase() -> void:
	for item in item_container.get_children():
		if (item is ShopItem):
			item.update_item_labels()

## Close the shop with the UI button
func _on_button_pressed() -> void:
	get_tree().paused = false
	shop_closed.emit()
