class_name IntroCutscene
extends Control
## Runs the text for the introductory cutscene of the game

## Signals
signal cutscene_finished

## Child nodes
@export var story_label: Label ## The Label used to display the cutscene text

## Cutscene text
@onready var cutscene_text: Array[String] = [
	"Look upon this world, my disciple. They know not of the great works of our mighty Galactic Federation.",
	"I am sending you to its surface on a mission. Spread the words and deeds of the mighty Lord Xenu among its people.",
	"This world takes %d days to complete a REVOLUTION around its dying star. This is your time limit." % Global.DAY_LIMIT,
	"Here. Take this heavenly TO-DO LIST. Press [Tab] to open it.",
	"Fulfill its objectives before time runs out, and trigger a REVOLUTION on this world for the might and glory of Xenu!"
]
@onready var cutscene_idx: int = 0 ## Index to the current String in the cutscene text array
@onready var letter_idx: int = 0 ## Index to the current letter in at cutscene_idx
@onready var delay_amt: float = 0.05 ## Time in seconds between letters in the scrolling text
@onready var letter_delay = delay_amt
@onready var adv: bool = false

## Game loop
func _process(delta: float) -> void:
	if (letter_delay > delta):
		letter_delay -= delta
	else:
		letter_delay = delay_amt
		adv = advance_text()
	# Poll for input on advance
	if (Input.is_action_just_pressed("cutscene_advance")):
		if (adv):
			if (cutscene_idx < cutscene_text.size() - 1):
				# Proceed to the next line
				cutscene_idx += 1
				letter_idx = 0
			else:
				# End the cutscene and begin the main gameplay
				cutscene_finished.emit()
				queue_free()
		else:
			# Fill out the rest of the label
			while (!adv):
				adv = advance_text()

## Advance the text - return bool indicates whether end of the line has been reached
func advance_text() -> bool:
	if (letter_idx < cutscene_text[cutscene_idx].length()):
		letter_idx += 1
		story_label.set_text(cutscene_text[cutscene_idx].left(letter_idx))
		return false
	else:
		return true
