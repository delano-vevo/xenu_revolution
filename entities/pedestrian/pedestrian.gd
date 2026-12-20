class_name Pedestrian
extends Node2D
## Implements a passer-by to liven up the sidewalk scene (can't actually be recruited though)

## Child nodes
@export var sprite: Sprite2D
@export var anim_player: AnimationPlayer

## Gameplay variables
@onready var targ_pos: Vector2 ## The offscreen position to which the pedestrian will walk
@export var walk_speed: float = 60.0

## Initialize
func _ready() -> void:
	sprite.frame = randi_range(0, sprite.hframes * sprite.vframes)
	anim_player.play("walk")

## Game loop
func _process(delta) -> void:
	if (global_position.distance_to(targ_pos) > walk_speed * delta):
		var move_dir: Vector2 = global_position.direction_to(targ_pos).normalized() * walk_speed
		global_position += move_dir * delta
	else:
		# targ_pos will always be offscreen - delete this
		queue_free()
