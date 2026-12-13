class_name Main
extends Node2D
## The controller for the main game scene

## Constants
const MAX_COOLDOWN_REDUCTION = 0.9 ## The maximum percentage cooldown reduction the player can stack

## Child nodes
@export var gameplay_gui: GameplayGUI
@export var current_level: Level

## Gameplay variables
@onready var thetans: float = 100.0 # TODO: float or int?
# TODO: should this be a flat additive percentage, or an array of percentages added in sequence for asymptotic reduction over linear?
# Will play with this in a future branch, for now just get shit working lmao
@onready var cooldown_reduction: float = 0.0 ## The amount of cooldown reduction applied to all timers

## Initialize
func _ready() -> void:
	gameplay_gui.thetan_counter.set_thetan_count(thetans)

## Called when an Entity generates Thetans
func _on_thetans_gained(amount: float, entity: Entity) -> void:
	thetans += amount
	var thetan = LoadResources.THETAN_TSCN.instantiate()
	thetan.global_position = entity.thetan_position()
	add_child(thetan)
	# Update the UI
	# TODO: should this be done from thetan.gd instead to make the FX more contiguous with the UI?
	gameplay_gui.thetan_counter.set_thetan_count(thetans)

## Called from individual units to apply cooldown reduction
func apply_cooldown_reduction(amount: float) -> void:
	# Make sure amount is within reasonable bounds
	if (amount > 0 and amount < 1):
		cooldown_reduction = clampf(cooldown_reduction + amount, 0, MAX_COOLDOWN_REDUCTION)
	print("Cooldowns reduced by %.0f percent" % (cooldown_reduction * 100))

## Applies cooldown reduction to a cooldown value and returns
func get_reduced_cooldown(base_cooldown: float) -> float:
	return base_cooldown * (1-cooldown_reduction)
