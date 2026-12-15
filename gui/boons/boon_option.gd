class_name BoonOption
extends Control
## Implements a single option in the pick-three boon system

## Signals
signal boon_chosen ## Signals to the UI that a boon has been chosen & the menu can be closed

## Child nodes
@export var desc_label: Label ## Displays the description of the selected boon

## Internal variables
@export var boon: Boon ## The Boon to be applied when this is selected; exposed to the editor for testing

## Initialize
func set_boon(_boon: Boon) -> void:
	print("setting boon")
	boon = _boon
	print(boon.desc_str())
	desc_label.set_text(boon.desc_str())

## Handle signal from "SELECT" button to apply boon
func _on_button_pressed() -> void:
	# Apply this selection's boon to the game
	boon.do_boon()
	# Boon chosen - signal to the UI to close it down
	boon_chosen.emit()
