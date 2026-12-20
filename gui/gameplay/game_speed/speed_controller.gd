class_name SpeedController
extends HBoxContainer
## Implements a controller for game speed

## Input handler - apply keybinds to game speed
func _unhandled_input(event: InputEvent) -> void:
	if (event is InputEventKey):
		if (Input.is_action_just_pressed("speed_pause")):
			get_viewport().set_input_as_handled()
			set_speed_paused()
		elif (visible):
			if (Input.is_action_just_pressed("speed_normal")):
				get_viewport().set_input_as_handled()
				set_speed_normal()
			elif (Input.is_action_just_pressed("speed_2x")):
				get_viewport().set_input_as_handled()
				set_speed_2x()
			elif (Input.is_action_just_pressed("speed_4x")):
				get_viewport().set_input_as_handled()
				set_speed_4x()

## Speed controllers - called from button inputs & keybinds
func set_speed_paused() -> void:
	get_tree().paused = !get_tree().paused
func set_speed_normal() -> void:
	get_tree().paused = false
	Engine.time_scale = 1.0
func set_speed_2x() -> void:
	get_tree().paused = false
	Engine.time_scale = 2.0
func set_speed_4x() -> void:
	get_tree().paused = false
	Engine.time_scale = 4.0
