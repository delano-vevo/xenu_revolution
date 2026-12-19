class_name GameplayGUI
extends Control
## Controller for all the in-gameplay GUI/HUD elements

## Child nodes
@export var thetan_counter: ThetanCounter
@export var day_night_planet: DayNightPlanet
@export var day_count_label: Label
@export var unit_info: UnitInfo
@export var unit_count: UnitCount
@export var speed_controller: SpeedController

## Update day counter
func set_day_count(days_elapsed: int) -> void:
	day_count_label.set_text("DAY " + str(days_elapsed+1))
