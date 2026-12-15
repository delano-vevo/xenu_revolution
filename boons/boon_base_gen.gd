class_name BoonBaseGen
extends Boon
## A Boon that boost base Thetan generation

@export var amount: float = 1.0 ## The amount by which Thetan gen is boosted

func do_boon() -> void:
	Global.get_main().apply_base_thetan_gen(amount)

func desc_str() -> String:
	return "Boosts base Thetan generation in all units by %.0f" % amount
