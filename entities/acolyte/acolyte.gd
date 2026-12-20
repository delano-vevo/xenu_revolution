class_name Acolyte
extends Follower
## Implements an Acolyte-type follower that speeds up recruiting and decreases base unit cost

## Gameplay variables
@export var base_discount: float = 1.0 ## The discount applied to future purchases with this unit active
@export var spawn_freq_boost: float = 0.01 ## The percent amount by which to increase spawn frequency (0..1)

## On purchase buffs
func on_purchase() -> void:
	grab_sfx.play()
	Global.get_main().apply_base_discount(base_discount)
	Global.get_spawner().increase_spawn_frequency(spawn_freq_boost)

## Remove buffs when fed to the portal
func fed_to_portal() -> void:
	grab_sfx.play()
	Global.get_main().apply_base_discount(-base_discount)
	Global.get_spawner().increase_spawn_frequency(-spawn_freq_boost)
	super()

## Description string
func desc_str() -> String:
	return "Discount all units by %.0f Thetans; boosts follower acquisition by %.0f%%" % [base_discount, spawn_freq_boost]
