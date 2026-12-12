class_name ThetanCounter
extends Control
## A UI element for keeping track of the player's accumulated Thetans

## Child nodes
@export var thetan_count: Label ## The label that displays the amount of thetans

## Set the thetan count
func set_thetan_count(amount: float) -> void:
	thetan_count.set_text("%.0f" % amount)
