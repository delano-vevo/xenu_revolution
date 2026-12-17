class_name PlanetFromSpace
extends SubViewportContainer
## Implements a controller for the main menu background & intro cutscene

## Child nodes
@export var cutscene_anim: AnimationPlayer
@export var planet_anim: AnimationPlayer ## Animates the rotation & lighting of the planet

## Initialize
func _ready() -> void:
	planet_anim.play("rotate")
