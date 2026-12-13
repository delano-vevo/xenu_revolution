class_name UnitSpawner
extends Node2D
## Handles the spawning of potential followers for the player to spend their hard-earned Thetans on

## Constants
const SPAWN_MARGIN: float = 16.0 ## The offscreen margin where units will spawn
## The center-screen rectangle where potential recruits will loiter until they're purchased or time out and leave
const TARG_POS_RECT: Rect2 = Rect2(Vector2(120, 144), Vector2(80, 48))
## Spawn range on the Y axis for new units
const SPAWN_Y_MIN: float = 144.0
const SPAWN_Y_MAX: float = 192.0

## Input handler (for testing inputs)
func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("debug_1")):
		spawn_unit(LoadResources.FOLLOWER_TSCN)
	elif (Input.is_action_just_pressed("debug_2")):
		spawn_unit(LoadResources.SIGNGUY_TSCN)

## Spawn a unit of the provided type
func spawn_unit(unit_type: PackedScene) -> Entity:
	print("Spawning new unit")
	var new_unit: Entity = unit_type.instantiate()
	# Randomly assign the new unit to the left or right side
	var which_side: int = randi_range(0,1)
	if (which_side == 0): # Left
		new_unit.global_position.x = -SPAWN_MARGIN
	else: # Right
		new_unit.global_position.x = Global.LEVEL_SIZE.x + SPAWN_MARGIN
	# Randomize the new unit's spawn Y position within bounds
	new_unit.global_position.y = randf_range(SPAWN_Y_MIN, SPAWN_Y_MAX)
	# Assign the new unit a target move position in the middle of the screen
	new_unit.targ_pos = Vector2(
		randf_range(TARG_POS_RECT.position.x, TARG_POS_RECT.position.x + TARG_POS_RECT.size.x),
		randf_range(TARG_POS_RECT.position.y, TARG_POS_RECT.position.y + TARG_POS_RECT.size.y)
	)
	# Add the new unit to the main game scene
	Global.get_main().add_child(new_unit)
	new_unit.thetans_gained.connect(Global.get_main()._on_thetans_gained)
	# Return a reference to the new unit
	return new_unit
