extends State

func state_entered(parent: Entity) -> void:
	# Play the animation
	parent.anim_player.play("worship")
	# Apply cooldown reduction in Main.gd
	Global.get_main().apply_cooldown_reduction(parent.cooldown_reduction)
