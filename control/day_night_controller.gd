class_name DayNightController
extends Node2D
## Controls the game's day/night cycle

## Signals
signal day_start ## Emitted when the day begins
signal day_end ## Emitted when the day ends and night begins

## Child nodes
@export var day_night_timer: Timer ## The Timer used to control the day/night cycle

## Gameplay variables
@export var day_length: float ## The length of a day, in seconds
