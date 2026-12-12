class_name MouseArea
extends Area2D
## An Area2D that detects mouseover & click in a provided shape

## Signals
signal clicked ## Emitted when this is clicked

## Internal variables
@onready var mouse_over: bool = false

## Mouse detection signals
func _on_mouse_entered() -> void:
	mouse_over = true
	print("mouse")
func _on_mouse_exited() -> void:
	mouse_over = false
	print("no mouse")

## Input handler
func _unhandled_input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("buy_unit") and mouse_over):
		clicked.emit()
		get_viewport().set_input_as_handled()
