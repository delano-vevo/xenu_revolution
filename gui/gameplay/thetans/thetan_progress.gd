class_name ThetanProgress
extends TextureProgressBar
## Implements a simple little progress display for thetan-generating Entities

## Linked nodes
@export var timer: ThetanTimer ## The timer corresponding to the progress

## Game loop
func _process(_delta: float) -> void:
	# Poll timer for progress value
	if (is_instance_valid(timer)):
		value = (timer.time_left/timer.wait_time) * 100
