class_name Level
extends Node2D
## Implements an area for the game, progressed through upgrades; encapsulates data for
## positioning of units and obstacles, among other things

## Constants
const SPAWN_MARGIN: float = 16.0 ## The offscreen margin where units will spawn

## An array of rectangles in which followers can stand as they generate their Thetans
@export var follower_zones: Array[Rect2]
## A zone on the screen where potential new followers gather to be recruited
@export var targ_pos_rect: Rect2
@export var spawn_y_min: float ## The minimum Y spawn position for new units
@export var spawn_y_max: float ## The maximum Y spawn position for new units
@onready var portal_pos: Vector2 = Vector2(80,100) ## The position where the Hungry Portal resides in the level
@onready var draw_zones: bool = false ## Whether to draw the potential follower zones or not
@export var preacher_pos: Vector2 ## The position for the player-surrogate Preacher unit to stand

## Initializer
func start_level(preacher: Preacher, portal: HungryPortal) -> void:
	# Set up the preacher & portal in their relevant locations
	preacher.global_position = preacher_pos
	if (is_instance_valid(portal)): # Only do this AFTER the portal has spawned!
		portal.global_position = portal_pos
	# Check all Entities in the scene tree and randomize their positions within the follower zones if needed
	for entity in get_tree().get_nodes_in_group("entities"):
		# Check if this entity was bought before moving it
		# NOTE: This will absolutely cause a problem if the level swaps while the player is holding a unit
		if (entity.bought and entity is not Preacher):
			# Check position validity
			var is_pos_valid = false
			for zone in follower_zones:
				if zone.has_point(entity.global_position):
					is_pos_valid = true
			# For invalid positions, randomize within the zones
			if (!is_pos_valid):
				entity.global_position = get_random_worship_position()

## Get a valid random point within a follower zone
func get_random_worship_position() -> Vector2:
	var rect: Rect2 = follower_zones[randi_range(0, follower_zones.size()-1)]
	return Vector2(randf_range(rect.position.x, rect.position.x + rect.size.x),
					randf_range(rect.position.y, rect.position.y + rect.size.y))

## Checks whether a given point is a valid position for a follower
func is_follower_position_valid(pos: Vector2) -> bool:
	for rect in follower_zones:
		if rect.has_point(pos):
			return true
	# No success indicated - failure
	return false

## Gives a unit a random spawn position in the level
func set_unit_spawn_position(new_unit: Node2D) -> void:
	# Randomly assign the new unit to the left or right side
	var which_side: int = randi_range(0,1)
	if (which_side == 0): # Left
		new_unit.global_position.x = -SPAWN_MARGIN
	else: # Right
		new_unit.global_position.x = Global.LEVEL_SIZE.x + SPAWN_MARGIN
	# Randomize the new unit's spawn Y position within bounds
	new_unit.global_position.y = randf_range(spawn_y_min, spawn_y_max)
	# Assign the new unit a target move position in the middle of the screen
	new_unit.targ_pos = Vector2(
		randf_range(targ_pos_rect.position.x, targ_pos_rect.position.x + targ_pos_rect.size.x),
		randf_range(targ_pos_rect.position.y, targ_pos_rect.position.y + targ_pos_rect.size.y)
	)

## Custom draw function w/ highlighting on follower placement zones
func _draw() -> void:
	if (draw_zones):
		for zone in follower_zones:
			draw_rect(zone, Color("4f8fba", 0.75))
