class_name Main
extends Node2D
## The controller for the main game scene

## Constants
const MAX_COOLDOWN_REDUCTION = 0.9 ## The maximum percentage cooldown reduction the player can stack
const GAME_START_TSCN: PackedScene = preload("res://gui/screens/start_of_game/GameStart.tscn")
const INCR_PER_PURCHASE: Dictionary[Enum.UnitType, float] = {
	Enum.UnitType.FOLLOWER: 5.0,
	Enum.UnitType.SIGNBEARER: 10.0,
	Enum.UnitType.DEACON: 50.0,
	Enum.UnitType.ACOLYTE: 100.0
}

## Child nodes
@export var gameplay_gui: GameplayGUI
@export var current_level: Level
@export var day_night_controller: DayNightController
@export var unit_spawner: UnitSpawner
@onready var portal: HungryPortal # Set at runtime
@export var todo_list: TodoList
@export var preacher: Preacher
@export var boon_layer: CanvasLayer
@export var shop_layer: CanvasLayer
@export var open_shop_button: Button
@export var win_anim: AnimationPlayer
@export var win_screen: Control
@export var lose_screen: Control
@export var music_loop: AudioStreamPlayer
@export var ambiance: AudioStreamPlayer

## Gameplay variables
@onready var thetans: float = 0.0
# TODO: should this be a flat additive percentage, or an array of percentages added in sequence for asymptotic reduction over linear?
# Will play with this in a future branch, for now just get shit working lmao
@onready var cooldown_reduction: float = 0.0 ## The amount of cooldown reduction applied to all timers
@onready var base_thetans: float = 0.0 ## A base number of Thetans added to every thetan generation
@onready var days_elapsed: int = 0 ## The number of days since the start of the run (indexed from 1)
@onready var objectives: Array[Objective]
@onready var thetan_boost_percent: float = 0.0 ## A percentage (0..n] by which thetan generation can be boosted
@onready var base_discount: float = 0.0 ## A discount applied to all unit purchases
# Controls the win conditions - once a number of win conditions equal to num_win_conditions
# have been triggered from RewardWinCondition, the player wins the game!
@onready var win_conditions_completed: int = 0
@export var num_win_conditions: int = 3
@onready var num_sacrifices: int = 0
@onready var webinar_followers: int = 0
@onready var automatic_portal: bool = false ## Tracks the portal upgrade that automatically eats unpurchased followers

## Initialize
func _ready() -> void:
	# Fade in the music :)
	var music_tween: Tween = get_tree().create_tween()
	music_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	music_tween.tween_property(music_loop, "volume_db", -6.0, 2.0)
	# Load in the Objectives
	for obj in $Objectives.get_children():
		if (obj is Objective):
			objectives.append(obj)
	# Initialize the UI elements
	gameplay_gui.thetan_counter.set_thetan_count(thetans)
	todo_list.initialize_list(objectives)

## Gameplay loop
func _process(_delta: float) -> void:
	# Update day/night cycle GUI
	gameplay_gui.day_night_planet.set_day_progress(day_night_controller.get_day_progress_percentage())
	# Poll for mouse over for unit info GUI
	# TODO: this might be horribly inefficient, can't imagine it will matter on desktop
	# but this will need tested in a web build EXPEDITIOUSLY
	var show_mouse_over: bool = false
	for entity in get_tree().get_nodes_in_group("entities"):
		if (entity.mouse_area.mouse_over and entity.can_buy()):
			gameplay_gui.unit_info.show_unit(entity)
			show_mouse_over = true
			break
	if (!show_mouse_over):
		gameplay_gui.unit_info.hide_panel()

## Input handler
func _input(_event: InputEvent) -> void:
	if (Input.is_action_just_pressed("toggle_list")):
		todo_list.visible = !todo_list.visible # TODO: have an epic transition Tween here?
	elif (Input.is_action_just_pressed("mute_music")):
		AudioServer.set_bus_mute(AudioServer.get_bus_index("Music"), !AudioServer.is_bus_mute(AudioServer.get_bus_index("Music")))

## Unlock the speed controls once the player earns them
func unlock_speed_controls() -> void:
	gameplay_gui.speed_controller.visible = true

## Opens up the shop window
func open_shop() -> void:
	shop_layer.visible = true
	get_tree().paused = true

## Ticks up the win conditions
func tick_win_conditions() -> void:
	win_conditions_completed += 1

## Called when the portal eats a follower
func _on_portal_eat() -> void:
	num_sacrifices += 1

## Called when an Entity generates Thetans
func _on_thetans_gained(amount: float, entity: Entity) -> void:
	# Apply base thetan boost to the provided amount
	thetans += get_thetans_gained(amount)
	# Generate the FX for Thetan gain
	var thetan = LoadResources.THETAN_TSCN.instantiate()
	thetan.global_position = entity.thetan_position()
	add_child(thetan)
	# Update the UI
	# TODO: should this be done from thetan.gd instead to make the FX more contiguous with the UI?
	update_thetan_counter()

## Called to get the actual amount of Thetans generated from a base amount
func get_thetans_gained(base: float) -> float:
	return (base + base_thetans) * (1.0 + thetan_boost_percent)

## Apply a percentage buff to Thetan generation
func apply_thetan_buff_percent(amount: float) -> void:
	thetan_boost_percent += amount

## Applies the Thetan discount to a unit purchase
func apply_base_discount(amount: float) -> void:
	base_discount += amount

## Gets the price of a unit with the discount taken into consideration
func get_discounted_price(price: float, unit_type: Enum.UnitType) -> float:
	# First apply cost up from # of this type purchased
	var real_price: float = price + (get_amount_of_type(unit_type) * INCR_PER_PURCHASE[unit_type])
	# Then add the discount
	if (real_price-base_discount <= 0):
		return 1.0 # Never let the price drop to free
	else:
		return real_price-base_discount

## Gets the number of units of a certain type
func get_amount_of_type(type: Enum.UnitType) -> int:
	var count: int = 0
	for entity in get_tree().get_nodes_in_group("entities"):
		if (entity.unit_type == type and entity.bought):
			count += 1
	return count

## Called to update the UI for the Thetan counter
func update_thetan_counter() -> void:
	gameplay_gui.thetan_counter.set_thetan_count(thetans)

## Called from individual units to apply cooldown reduction
func apply_cooldown_reduction(amount: float) -> void:
	# Make sure amount is within reasonable bounds
	if (amount > -1 and amount < 1):
		cooldown_reduction = clampf(cooldown_reduction + amount, 0, MAX_COOLDOWN_REDUCTION)

## Applies cooldown reduction to a cooldown value and returns
func get_reduced_cooldown(base_cooldown: float) -> float:
	return base_cooldown * (1-cooldown_reduction)

## Called from individual units to buff or nerf base Thetan generation rate
func apply_base_thetan_gen(amount: float) -> void:
	base_thetans += amount

## End of the day - signalled from day night controller
func _on_day_end() -> void:
	var amb_tween: Tween = get_tree().create_tween()
	amb_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	amb_tween.tween_property(ambiance, "volume_db", -80.0, 1.0)
	for light in get_tree().get_nodes_in_group("streetlights"):
		light.toggle_on()
	# Check for win con
	if (win_conditions_completed >= num_win_conditions):
		if (win_screen.modulate.a == 0):
			win_anim.play("win")
			Engine.time_scale = 1.0
			gameplay_gui.visible = false
			win_screen.visible = true
			win_screen.reset_options.set_active()
			# Keep the portal from going forever, also stop the flow of time
			day_night_controller.process_mode = Node.PROCESS_MODE_DISABLED
			unit_spawner.process_mode = Node.PROCESS_MODE_DISABLED
			if (is_instance_valid(portal)):
				portal.process_mode = Node.PROCESS_MODE_DISABLED
	else:
		# Show the commune button in the gameplay GUI
		open_shop_button.visible = true

## Start of a new day - signalled from day night controller
func _on_day_start() -> void:
	var amb_tween: Tween = get_tree().create_tween()
	amb_tween.set_pause_mode(Tween.TWEEN_PAUSE_PROCESS)
	amb_tween.tween_property(ambiance, "volume_db", -16.0, 1.0)
	for light in get_tree().get_nodes_in_group("streetlights"):
		light.toggle_on()
	# Hide the commune button
	open_shop_button.visible = false
	# Update the day counter internally & in GUI
	days_elapsed += 1
	gameplay_gui.set_day_count(days_elapsed)
	# Check for lose condition
	if (days_elapsed >= Global.DAY_LIMIT and lose_screen.modulate.a == 0):
		win_anim.play("lose")
		Engine.time_scale = 1.0
		gameplay_gui.visible = false
		lose_screen.reset_options.set_active()
		# Keep the portal from going forever, also stop the flow of time
		unit_spawner.process_mode = Node.PROCESS_MODE_DISABLED
		day_night_controller.process_mode = Node.PROCESS_MODE_DISABLED
		if (is_instance_valid(portal)):
			portal.process_mode = Node.PROCESS_MODE_DISABLED

## Sets the GUI element to display unit previews for a specified unit
func show_unit_info(unit: Entity):
	gameplay_gui.unit_info.show_unit(unit)

## Called when an Entity is added to the player's followers
func _on_entity_added() -> void:
	set_follower_count(get_follower_count())
## Called when an Entity is destroyed
func _on_entity_removed() -> void:
	set_follower_count(get_follower_count()-1) # Subtract 1 to account for the entity that just got deleted

## Counts up and returns the number of followers the player has amassed
func get_follower_count() -> int:
	# Count up entites
	var count: int = 0
	for entity in get_tree().get_nodes_in_group("entities"):
		if (entity.bought == true):
			count += 1
	# Apply virtual follower count from Webinars
	return count + webinar_followers

## Updates the GUI element counting the player's followers
func set_follower_count(amount: int) -> void:
	gameplay_gui.unit_count.set_unit_count(amount)

## Checks all the completion conditions on active Objectives
func check_objectives() -> void:
	# Check the objectives
	for objective in objectives:
		if (!objective.complete):
			objective.check_objective()
	# Pass progress along to the UI
	todo_list.update_progress()

## Handles grab & release signals from Followers for placement zone rendering in Level
func _on_follower_grabbed() -> void:
	current_level.draw_zones = true
	current_level.queue_redraw()
func _on_follower_released() -> void:
	current_level.draw_zones = false
	current_level.queue_redraw()

## Switches the current level
func change_level(new_lvl_tscn: PackedScene) -> void:
	var new_level: Level = new_lvl_tscn.instantiate()
	# Remove the old level
	current_level.queue_free()
	# Add in the new level
	add_child(new_level)
	current_level = new_level
	current_level.start_level(preacher, portal)

## Called when the portal signals for a new boon
func _on_portal_boon() -> void:
	var boon_select = LoadResources.BOON_SELECT_TSCN.instantiate()
	boon_layer.add_child(boon_select)
	get_tree().paused = true

## Close the shop
func _on_shop_closed() -> void:
	shop_layer.visible = false
