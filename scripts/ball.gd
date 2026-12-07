extends Area2D


var speed = Global.speed

var screen_size: Vector2
var bounce: bool = false # To be removed
var velocity: Vector2 = Vector2.ZERO

@onready var HitSoundEmitter = $HitSoundEmitter

func coinflip(): # Returns 1 or -1, to determine the ball's initial velocity.
	var coin = randi() % 2
	if coin:
		return 1
	else:
		return -1

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	speed = Global.speed
	screen_size = get_viewport_rect().size
	velocity = Vector2(coinflip(),coinflip()) # Calculate starting velocity, 1 or -1 on either axis. 
	# print("Ball velocity is", velocity) # Debug


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity = Vector2(velocity.normalized().x * speed, velocity.normalized().y * speed)
	position += velocity * delta
	position = position.clamp(Vector2(9,9), screen_size - Vector2(9,9))



func _on_vertical_bound_hit(area: Area2D) -> void:  # Ceiling or floor hit
	velocity = velocity * Vector2(1.1,-1) # Change heading
	Global.emit_sound(HitSoundEmitter, "res://sounds/boop2.wav")
	# Global.speed *= 1.01

	

func _on_player_paddle_hit(area: Area2D) -> void:  # Player's paddle hit
	velocity = velocity * Vector2(-1,1) + (($"../PlayerPaddle".velocity / 3)) # Change heading
	Global.emit_sound(HitSoundEmitter, "res://sounds/boop1.wav")
	# Global.speed *= 1.05

func _on_cpu_paddle_hit(area: Area2D) -> void:  # Opponent paddle hit
	velocity = velocity * Vector2(-1,1) + (($"../CPUPaddle".velocity)) # Change heading
	Global.emit_sound(HitSoundEmitter, "res://sounds/boop1.wav")
	# Global.speed *= 1.05
