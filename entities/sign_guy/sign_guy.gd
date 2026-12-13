class_name SignGuy
extends Follower
## Implements a basic unit type that provides a passive speed buff to other units

## Gameplay variables
@export var cooldown_reduction: float = 0.02 ## A percentage (0-1 bounded) by which this unit speeds up other timers
