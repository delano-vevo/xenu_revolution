class_name BoonSelect
extends Control
## It's motherfucking pick 3 time, baby

## Child nodes
@export var boon_container: HBoxContainer

## Input handler
func _input(event: InputEvent) -> void:
	if (event is InputEventKey and event.is_action_pressed("debug_1")):
		get_tree().paused = false
		queue_free()

## Initialize w/ 3 semi-random options
func _ready() -> void:
	# For now, just use the three base boon types, one of each, w/ slightly randomized values
	# Follower cooldown
	var option1: BoonOption = LoadResources.BOON_OPTION_TSCN.instantiate()
	var boon1 = LoadResources.BOONS[Enum.BoonType.FOLLOWERS].new()
	boon1.amount = randf_range(0.03, 0.06)
	option1.set_boon(boon1)
	# Base thetan generation
	var option2: BoonOption = LoadResources.BOON_OPTION_TSCN.instantiate()
	var boon2 = LoadResources.BOONS[Enum.BoonType.BASE_GEN].new()
	boon2.amount = randf_range(1.0, 2.0)
	option2.set_boon(boon2)
	# Thetan gen cooldown reduction
	var option3: BoonOption = LoadResources.BOON_OPTION_TSCN.instantiate()
	var boon3 = LoadResources.BOONS[Enum.BoonType.COOLDOWN].new()
	boon3.amount = randf_range(0.01, 0.025)
	option3.set_boon(boon3)
	# Add the options for the player
	boon_container.add_child(option1)
	boon_container.add_child(option2)
	boon_container.add_child(option3)
	option1.boon_chosen.connect(_on_boon_selected)
	option2.boon_chosen.connect(_on_boon_selected)
	option3.boon_chosen.connect(_on_boon_selected)

## Signal to close from the children
func _on_boon_selected() -> void:
	get_tree().paused = false
	queue_free()
