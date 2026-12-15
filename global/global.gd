extends Node

const LEVEL_SIZE: Vector2 = Vector2(320, 240)
const OFFSCREEN_MARGIN: float = 32.0

func get_main() -> Main:
	return get_tree().get_current_scene()

func get_spawner() -> UnitSpawner:
	return get_main().unit_spawner

func get_level() -> Level:
	return get_tree().get_current_scene().current_level
