class_name BoonCooldown
extends Boon
## Implements a Boon that applies a cooldown reduction when selected

@export var amount: float ## The amount as a percentage (0..1) by which this reduces global cooldowns

func do_boon() -> void:
	Global.get_main().apply_cooldown_reduction(amount)

func desc_str() -> String:
	return "Reduces cooldown of all Thetan-generating units by %.0f percent" % (amount * 100)
