class_name RewardUnlockUnit
extends Reward
## Implements a type of reward that unlocks a new type of unit!

@export var unit: Enum.UnitType ## The type of unit to begin spawning as a reward
@export var spawn_weight: float ## The starting weight in the spawner given to this unit type

func do_reward() -> void:
	Global.get_main().unit_spawner.add_unit_type(LoadResources.FOLLOWER_TYPES[unit], spawn_weight)
	# Also add in a sneaky new spawner
	Global.get_main().unit_spawner.add_new_spawner()

func desc_str() -> String:
	return "A new type of follower will appear..."
