extends Node2D
## The controller for the main game scene

## Child nodes
@export var gameplay_gui: GameplayGUI

## Gameplay variables
@onready var thetans: float = 0.0 # TODO: float or int?

## Called when an Entity generates Thetans
func _on_thetans_gained(amount: float, entity: Entity) -> void:
	thetans += amount
	var thetan = LoadResources.THETAN_TSCN.instantiate()
	thetan.global_position = entity.global_position
	add_child(thetan)
	# Update the UI
	# TODO: should this be done from thetan.gd instead to make the FX more contiguous with the UI?
	gameplay_gui.thetan_counter.set_thetan_count(thetans)
