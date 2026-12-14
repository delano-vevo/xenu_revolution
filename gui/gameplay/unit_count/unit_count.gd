class_name UnitCount
extends Control
## Implements a UI node for displaying the current number of units under the player's control

## Child nodes
@export var count_label: Label

## Updates the UI element with a provided count
func set_unit_count(amount: int) -> void:
	count_label.set_text(str(amount))
