class_name Car
extends Node2D
## Vroom vroom beep beep :)

const RIGHT_SIDE_Y: float = 202.0
const LEFT_SIDE_Y: float = 172.0

@export var sprite: Sprite2D
@export var drive_speed: float = 100.0
@onready var move_dir: int = 1

func _ready() -> void:
	sprite.frame = randi_range(0, sprite.hframes * sprite.vframes)
	var which_side: int = randi_range(0,1)
	if (which_side == 0):
		global_position.x = -Global.OFFSCREEN_MARGIN
		global_position.y = LEFT_SIDE_Y
	else:
		global_position.x = Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN
		global_position.y = RIGHT_SIDE_Y
		move_dir = -1
		sprite.flip_h = true

func _process(delta: float) -> void:
	# Move
	global_position.x += drive_speed * move_dir * delta
	# Check bounds
	if (global_position.x < -Global.OFFSCREEN_MARGIN-1 or global_position.x > Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN+1):
		queue_free()
