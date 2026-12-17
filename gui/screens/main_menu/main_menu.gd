class_name MainMenu
extends Control
## Implements the game's main menu

## Signals
signal start ## Emitted when player hits the button to start the game

## Propagate button signal up to game start controller
func _on_button_pressed() -> void:
	start.emit()
	queue_free()
