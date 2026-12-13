class_name DayNightController
extends Node2D
## Controls the game's day/night cycle

## Constants
const MIN_LIGHT_ENERGY = 0.2 ## The minimum energy for the "sun" light during the day cycle

## Signals
signal day_start ## Emitted when the day begins
signal day_end ## Emitted when the day ends and night begins

## Child nodes
@export var day_night_timer: Timer ## The Timer used to control the day/night cycle
@export var sun_light: DirectionalLight2D ## The light used to illuminate the daytime, i.e. the game's "sun"
@export var anim_player: AnimationPlayer ## Plays sunrise & sunset effects as animations

## Gameplay variables
@export var day_length: float ## The length of a day, in seconds
@export var night_length: float ## The length of a night, in seconds
@onready var is_day: bool = true ## Flag that indicates whether it's currently day or night time

## Initialize
func _ready() -> void:
	anim_player.play("sunrise")
	day_night_timer.start(day_length)

## Game loop
func _process(_delta: float) -> void:
	if (is_day):
		# Poll time remaining on the day_night_timer
		sun_light.rotation_degrees = 180.0 - (180.0 * (day_night_timer.time_left/day_length))

## Toggle day/night when the timer hits
func _on_day_night_timer_timeout() -> void:
	if (is_day):
		day_end.emit()
		is_day = false
		anim_player.play("sunset")
		day_night_timer.start(night_length)
	else:
		day_start.emit()
		is_day = true
		anim_player.play("sunrise")
		day_night_timer.start(day_length)

## Get the day/night progress as a percentage
func get_day_progress_percentage() -> float:
	var total_length: float = day_length + night_length
	var day_progress: float
	if (is_day):
		day_progress = day_night_timer.time_left
	else:
		day_progress = day_night_timer.time_left + day_length
	return (day_progress / total_length)
