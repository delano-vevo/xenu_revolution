class_name BoonFollowers
extends Boon
## Grants the player a boon that increases the amount of potential followers that come a-knockin'

@export var amount: float ## The amount by which spawn frequency will be increased - percentage (0..1)

func do_boon() -> void:
	Global.get_spawner().increase_spawn_frequency(amount)

func desc_str() -> String:
	return "Increases the frequency of potential followers by %.0f percent" % (amount * 100)
