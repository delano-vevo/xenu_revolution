extends Node

const LEVEL_SIZE: Vector2 = Vector2(320, 240)
const OFFSCREEN_MARGIN: float = 32.0
const LOCKED_STRING: String = "???????????????????????????????????????????????????????????????"
const DAY_LIMIT: int = 21
const IDLE_TIME: float = 6.0

@onready var num_purchased: Dictionary[Enum.UnitType, int] = {
	Enum.UnitType.FOLLOWER: 0,
	Enum.UnitType.SIGNBEARER: 0,
	Enum.UnitType.DEACON: 0,
	Enum.UnitType.ACOLYTE: 0,
}

func get_main() -> Main:
	return get_tree().get_current_scene()

func get_spawner() -> UnitSpawner:
	return get_main().unit_spawner

func get_level() -> Level:
	return get_tree().get_current_scene().current_level
