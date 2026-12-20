class_name MouseArea
extends Area2D
## An Area2D that detects mouseover & click in a provided shape
## NOTE: this should ALWAYS be a DIRECT child of an Entity type!

## Signals
signal clicked ## Emitted when this is clicked

## Internal variables
@onready var mouse_over: bool = false

## Mouse detection signals
func _on_mouse_entered() -> void:
	mouse_over = true
	Input.set_default_cursor_shape(Input.CURSOR_POINTING_HAND)
func _on_mouse_exited() -> void:
	mouse_over = false
	Input.set_default_cursor_shape(Input.CURSOR_ARROW)

## Input handler
func _unhandled_input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("buy_unit") and mouse_over):
		clicked.emit()
		get_viewport().set_input_as_handled()
