extends State

func state_entered(parent: Entity) -> void:
	# Play the worshipping animation
	parent.anim_player.play("worship")
	# Apply buff to all other units
	Global.get_main().apply_base_thetan_gen(parent.thetan_gen_boost)
