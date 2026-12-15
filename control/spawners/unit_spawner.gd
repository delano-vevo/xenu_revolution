class_name UnitSpawner
extends Node2D
## Handles the spawning of potential followers for the player to spend their hard-earned Thetans on

## Constants
## The center-screen rectangle where potential recruits will loiter until they're purchased or time out and leave
const TARG_POS_RECT: Rect2 = Rect2(Vector2(120, 144), Vector2(80, 48))
## The maximum number of concurrent entities waiting to be bought
const MAX_STANDBY: int = 5

## Child nodes
@export var spawn_timers: Array[SpawnTimer]

## Gameplay variables
## Maintain an internal RNG node for weighted randomization
@onready var rng: RandomNumberGenerator = RandomNumberGenerator.new()
## Pull an array of unit types to instantiate from the LoadResources singleton
@onready var spawn_tscn: Array[PackedScene] = [
	LoadResources.FOLLOWER_TSCN,
	LoadResources.SIGNGUY_TSCN,
	LoadResources.DEACON_TSCN
]
## To start, implementing a simple weighted randomization of the PackedScene resources
## stored in the array above; this can be made more robust later into the development cycle
@export var spawn_weights: PackedFloat32Array = PackedFloat32Array([2,1,0.5])

## Input handler (for testing inputs)
func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("debug_1")):
		spawn_unit(LoadResources.FOLLOWER_TSCN)
	elif (Input.is_action_just_pressed("debug_2")):
		spawn_unit(LoadResources.SIGNGUY_TSCN)
	elif (Input.is_action_just_pressed("debug_3")):
		spawn_unit(LoadResources.DEACON_TSCN)

## Spawn a random unit based on defined weights
func spawn_random_unit() -> Entity:
	return spawn_unit(spawn_tscn[rng.rand_weighted(spawn_weights)])

## Spawn a unit of the provided type
func spawn_unit(unit_type: PackedScene) -> Entity:
	# Check if too many entities are already waiting around to be bought
	var current_waiting: int = 0
	for entity in get_tree().get_nodes_in_group("entities"):
		if (entity.can_buy()):
			current_waiting += 1
	# Enfore max & spawn new unit if possible
	if (current_waiting < MAX_STANDBY):
		var new_unit: Entity = unit_type.instantiate()
		# Randomly assign the new unit to the left or right side
		Global.get_level().set_unit_spawn_position(new_unit)
		# Add the new unit to the main game scene
		Global.get_main().add_child(new_unit)
		# Connect all signals in the new Entity
		new_unit.thetans_gained.connect(Global.get_main()._on_thetans_gained)
		new_unit.entity_added.connect(Global.get_main()._on_entity_added)
		new_unit.entity_removed.connect(Global.get_main()._on_entity_removed)
		new_unit.grabbed.connect(Global.get_main()._on_follower_grabbed)
		new_unit.released.connect(Global.get_main()._on_follower_released)
		# Return a reference to the new unit
		return new_unit
	# No Entity spawned if MAX_STANDBY is exceeded
	else:
		return null

## Tie spawns to day/night cycle w/ signals from controller
func _on_day_start() -> void:
	for timer in spawn_timers:
		timer.stop()
func _on_day_end() -> void:
	for timer in spawn_timers:
		# Reuse the timeout handler to restart the timer - may cause unexpected issues in some nebulous future that isn't currently my problem
		timer._on_timeout()
