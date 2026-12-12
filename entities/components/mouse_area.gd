class_name MouseArea
extends Area2D
## An Area2D that detects mouseover in a provided shape

## Internal variables
@onready var mouse_over: bool = false

## Mouse detection signals
func _on_mouse_entered() -> void:
	mouse_over = true
func _on_mouse_exited() -> void:
	mouse_over = false
