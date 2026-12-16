class_name Shop
extends Control
## The controller for the Thetan shop

## Signals
signal shop_closed

## Input handler for closing the shop
func _input(event: InputEvent) -> void:
	if (event.is_action_pressed("shop_closed")):
		get_tree().paused = false
		shop_closed.emit()

## Close the shop with the UI button
func _on_button_pressed() -> void:
	get_tree().paused = false
	shop_closed.emit()
