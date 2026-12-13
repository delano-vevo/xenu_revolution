class_name ThetanTimer
extends Timer
## A timer that can be added to an entity to generate thetans on fixed time intervals
## NOTE: MUST be a DIRECT child of the Entity or the code will fail!

## Gameplay variables
@export var thetan_wait: float = 4.0 ## The wait time, in seconds, in between new Thetans generated
@export var thetan_gen: float = 1.0 ## The number of Thetans gained when the timer goes off
@onready var parent: Entity = get_parent()

## Initialize
func _ready() -> void:
	start(get_thetan_wait())

## On timeout, generate thetans and reset the countdown
func _on_timeout() -> void:
	parent.thetans_gained.emit(thetan_gen, parent)
	start(get_thetan_wait())

## Applies all necessary modifiers to the cooldown time
func get_thetan_wait() -> float:
	return Global.get_main().get_reduced_cooldown(thetan_wait)
