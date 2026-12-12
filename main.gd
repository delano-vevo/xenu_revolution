class_name Main
extends Node2D
## The controller for the main game scene

## Child nodes
@export var gameplay_gui: GameplayGUI

## Gameplay variables
@onready var thetans: float = 100.0 # TODO: float or int?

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
