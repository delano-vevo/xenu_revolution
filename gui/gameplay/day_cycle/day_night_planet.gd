class_name DayNightPlanet
extends SubViewportContainer
## Displays a UI element with a subviewport in a 3D world containing a representation of the planet in space

## Child nodes
@export var planet: CSGSphere3D
@export var sun_light: DirectionalLight3D

## Update rotation based on day progress
func set_day_progress(percent: float) -> void:
	sun_light.rotation_degrees.y = 270 + (percent * 360)
