class_name SpawnTimer
extends Timer
## Implements a timer with some specialized functionality for supporting a unit spawner

## Gameplay variables
@export var spawn_wait_min: float = 1.0 ## The minimum wait time between spawns, in seconds
@export var spawn_wait_max: float = 2.0 ## The maximum wait time between spawns, in seconds

## Initialize
func _ready() -> void:
	start(randf_range(spawn_wait_min, spawn_wait_max))

## Handle timeout
func _on_timeout() -> void:
	# Restart the timer
	start(randf_range(spawn_wait_min, spawn_wait_max))
