class_name UnitSpawner
extends Node2D
## Handles the spawning of potential followers for the player to spend their hard-earned Thetans on

## Constants
## The center-screen rectangle where potential recruits will loiter until they're purchased or time out and leave
const TARG_POS_RECT: Rect2 = Rect2(Vector2(120, 144), Vector2(80, 48))

## Input handler (for testing inputs)
func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("debug_1")):
		spawn_unit(LoadResources.FOLLOWER_TSCN)
	elif (Input.is_action_just_pressed("debug_2")):
		spawn_unit(LoadResources.SIGNGUY_TSCN)
	elif (Input.is_action_just_pressed("debug_3")):
		spawn_unit(LoadResources.DEACON_TSCN)

## Spawn a unit of the provided type
func spawn_unit(unit_type: PackedScene) -> Entity:
	var new_unit: Entity = unit_type.instantiate()
	# Randomly assign the new unit to the left or right side
	Global.get_level().set_unit_spawn_position(new_unit)
	# Add the new unit to the main game scene
	Global.get_main().add_child(new_unit)
	new_unit.thetans_gained.connect(Global.get_main()._on_thetans_gained)
	# Return a reference to the new unit
	return new_unit
