extends Area2D


var screen_size

var paddle_height = Global.paddle_height
var paddle_width = Global.paddle_width
var speed = Global.speed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	# hide()
	# $CollisionShape2D.disabled = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	var velocity = Vector2.ZERO
	speed = Global.speed / (2 * (2 * (float(Global.speed) / float(Global.base_speed)))) 
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
	position += velocity * delta
	position = position.clamp(Vector2(paddle_width,paddle_height), screen_size - Vector2(paddle_width,paddle_height))


func _on_area_entered(area: Area2D) -> void:
	pass
