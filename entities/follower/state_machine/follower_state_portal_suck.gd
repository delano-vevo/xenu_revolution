class_name FollowerStatePortalSuck
extends State
## Implements a state added to the FSM at runtime when the player purchases the upgrade
## that allows the portal to automatically suck up any unpurchased followers

@onready var move_spd: float = 100.0 ## The speed at which the portal sucks the follower
@onready var rot_spd: float = 120.0

func physics_process(delta: float, parent: Entity) -> State:
	if (!is_instance_valid(Global.get_main().portal)):
		return null
	var move_dir = parent.global_position.direction_to(Global.get_main().portal.global_position)
	if (parent.global_position.distance_to(Global.get_main().portal.global_position) > move_spd * delta):
		parent.global_position += move_dir * move_spd * delta
		parent.rotation_degrees += rot_spd * delta
	else:
		Global.get_main().portal.do_eat_unit()
		parent.queue_free()
	# No exit to this state, the only way out is death
	return null
