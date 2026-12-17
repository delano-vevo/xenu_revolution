extends Node2D
@export var light: PointLight2D
func toggle_on() -> void:
	light.visible = !light.visible
