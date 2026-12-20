class_name Follower
extends Entity
## Encompasses base functionalities for a bottom-level follower of Xenu

## Signals
# These are emitted from State children rather than this script itself
@warning_ignore("unused_signal")
signal grabbed
@warning_ignore("unused_signal")
signal released

## Child nodes
@export var walk_state: State
@export var idle_state: State
@export var worship_state: State
@export var buy_prompt: BuyPrompt
@export var thetan_progress: ThetanProgress
@export var invalid_pos: Sprite2D
@export var grab_anim: AnimationPlayer

## Gameplay variables
@export var thetan_wait: float = 4.0
@export var thetan_gen: float = 1.0
@onready var is_grabbed: bool = false ## A flag set in _unhandled_input for better tracking of grab in State nodes
@export var grab_offset: Vector2 = Vector2(0, 8)

## Internal variables
@onready var thetan_timer: ThetanTimer
@onready var grab_sfx: AudioStreamPlayer

## Initialize
func _ready() -> void:
	grab_sfx = AudioStreamPlayer.new()
	grab_sfx.stream = LoadResources.GRAB_SOUND
	grab_sfx.volume_db = -6.0
	grab_sfx.bus = "SFX"
	add_child(grab_sfx)
	invalid_pos.position += Vector2(0,-8)
	# Start animating
	anim_player.play("walk")
	# Invoke default entity constructor
	super()

## Timeout signal from idle state; if still idling, walk off the screen
func _on_idle_timer_timeout() -> void:
	# Check if the player has the automatic portal enabled; if so, assign the new state
	if (Global.get_main().automatic_portal):
		# TODO: should this check type and keep up with the ordered system or just say fuck it and yeet them all?
		var suck_state = FollowerStatePortalSuck.new()
		state_machine.add_child(suck_state)
		state_machine.change_state(suck_state)
	else:
		if (mouse_area.mouse_over):
			# Keep polling the timer
			idle_state.idle_timer.start(0.1)
		else:
			# Update target position
			var which_side: int = randi_range(0,1)
			if (which_side == 0): # Left
				targ_pos.x = -Global.OFFSCREEN_MARGIN - 2 # Add some extra offset to trigger queue_free() on arrival
			else: # Right
				targ_pos.x = Global.LEVEL_SIZE.x + Global.OFFSCREEN_MARGIN + 2
			# Set the state machine
			state_machine.change_state(walk_state)

## Click handler - use to grab from worship state
func on_click() -> void:
	if (state_machine.current_state == worship_state):
		grab_sfx.play()
		worship_state.grabbed = true

## Override buying criteria
func can_buy() -> bool:
	return (super() and state_machine.current_state == idle_state)

## Start the Thetan timer on purchase
func on_purchase() -> void:
	grab_sfx.play()
	thetan_timer = LoadResources.THETAN_TIMER_TSCN.instantiate()
	thetan_timer.thetan_wait = thetan_wait
	thetan_timer.thetan_gen = thetan_gen
	add_child(thetan_timer)
	thetan_progress.timer = thetan_timer
	thetan_progress.visible = true

## Description string
func desc_str() -> String:
	return "Generates %.0f Thetans every %.2f seconds" % [Global.get_main().get_thetans_gained(thetan_gen), Global.get_main().get_reduced_cooldown(thetan_wait)]
