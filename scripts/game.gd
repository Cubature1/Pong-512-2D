extends Node


var ball_position
var quit: float
@onready var emitter = $GameSound


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if Global.cheers:  # Is the player coming from a reset? (Did someone score)
		Global.emit_sound(emitter, "res://sounds/score.wav")
		Global.cheers = false  # Not technically necessary but it's ok
	Global.speed = Global.base_speed # Reset speed
	# Global.rounds_played = Global.cpu_score + Global.player_score
	# Global.speed *= (1 + (Global.rounds_played / 10))
	$PlayerPaddle.set_position($PlayerStartPosition.get_position())
	$CPUPaddle.set_position($CPUStartPosition.get_position())
	$Ball.set_position($BallStartPosition.get_position())

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("quit"):
		get_tree().quit(0)
