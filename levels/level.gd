class_name Level
extends Node2D
## Implements an area for the game, progressed through upgrades; encapsulates data for
## positioning of units and obstacles, among other things

## An array of rectangles in which followers can stand as they generate their Thetans
@export var follower_zones: Array[Rect2]

## Get a valid random point within a follower zone
func get_random_worship_position() -> Vector2:
	var rect: Rect2 = follower_zones[randi_range(0, follower_zones.size()-1)]
	return Vector2(randf_range(rect.position.x, rect.position.x + rect.size.x),
					randf_range(rect.position.y, rect.position.y + rect.size.y))
