class_name UnitSpawner
extends Node2D
## Handles the spawning of potential followers for the player to spend their hard-earned Thetans on

## Constants
## The center-screen rectangle where potential recruits will loiter until they're purchased or time out and leave
const TARG_POS_RECT: Rect2 = Rect2(Vector2(120, 144), Vector2(80, 48))
## The maximum number of concurrent entities waiting to be bought
const MAX_STANDBY: int = 5
const MAX_SPAWNERS: int = 5

## Child nodes
@export var spawn_timers: Array[SpawnTimer]

## Gameplay variables
## Maintain an internal RNG node for weighted randomization
@onready var rng: RandomNumberGenerator = RandomNumberGenerator.new()
## Pull an array of unit types to instantiate from the LoadResources singleton
@onready var spawn_tscn: Array[PackedScene] = [
	LoadResources.FOLLOWER_TYPES[Enum.UnitType.FOLLOWER],
]
## To start, implementing a simple weighted randomization of the PackedScene resources
## stored in the array above; this can be made more robust later into the development cycle
@onready var spawn_weights: PackedFloat32Array = PackedFloat32Array([1.5])

## Spawn a random unit based on defined weights
func spawn_random_unit() -> Entity:
	return spawn_unit(spawn_tscn[rng.rand_weighted(spawn_weights)])

## Adds a new type of unit to the randomized spawner
func add_unit_type(unit_type: PackedScene, rand_weight: float) -> void:
	spawn_tscn.append(unit_type)
	spawn_weights.append(rand_weight)

## Speeds up follower spawns by a specified percentage
func increase_spawn_frequency(amount: float) -> void:
	if (amount > -1 and amount < 1):
		for timer in spawn_timers:
			# TODO: this will disproportionately bring down the max vs the min
			# Maybe this is fine though?
			timer.spawn_wait_max *= (1-amount)
			timer.spawn_wait_min *= (1-amount)

## Adds a new spawner into the mix
func add_new_spawner() -> void:
	if (spawn_timers.size() < MAX_SPAWNERS):
		var new_spawner: SpawnTimer = LoadResources.SPAWN_TIMER_TSCN.instantiate()
		new_spawner.timeout.connect(spawn_random_unit)
		# Yeah yeah magic numbers bad practices blah blah it's the last damn night buddy
		new_spawner.spawn_wait_min = (8.0 + (spawn_timers.size() * 2))
		new_spawner.spawn_wait_max = (12.0 + (spawn_timers.size() * 2))
		add_child(new_spawner)
		spawn_timers.append(new_spawner)

## Spawn a random pedestrian to pass by on the sidewalk
func spawn_pedestrian() -> Pedestrian:
	if (Global.get_main().day_night_controller.is_day):
		var pedestrian: Pedestrian = LoadResources.PEDESTRIAN_TSCN.instantiate()
		Global.get_level().set_unit_spawn_position(pedestrian)
		var which_side: int = 1
		if (pedestrian.global_position.x > 0):
			which_side = 0
		if (which_side == 0): # Left
			pedestrian.targ_pos.x = -Global.OFFSCREEN_MARGIN - 2 # Add some extra offset to trigger queue_free() on arrival
		else: # Right
			pedestrian.targ_pos.x = Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN + 2
		Global.get_main().add_child(pedestrian)
		return pedestrian
	else:
		return null

## Spawn a unit of the provided type
func spawn_unit(unit_type: PackedScene) -> Entity:
	# Check if too many entities are already waiting around to be bought
	var current_waiting: int = 0
	for entity in get_tree().get_nodes_in_group("entities"):
		if (entity.can_buy()):
			current_waiting += 1
	# Enfore max & spawn new unit if possible
	# Also, only spawn new units during the daytime
	if (current_waiting < MAX_STANDBY and Global.get_main().day_night_controller.is_day):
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

## Spawns a car in the street
func spawn_car() -> Car:
	if (Global.get_main().day_night_controller.is_day):
		var new_car: Car = LoadResources.CAR_TSCN.instantiate()
		Global.get_main().add_child(new_car)
		return new_car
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
