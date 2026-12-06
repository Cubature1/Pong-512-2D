extends Area2D


var screen_size

var paddle_height = Global.paddle_height
var paddle_width = Global.paddle_width
var speed = Global.speed
var move_speed = 0

var up_pressed_time: float
var down_pressed_time: float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	# hide()
	# $CollisionShape2D.disabled = false


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta) -> void:
	var velocity = Vector2.ZERO
	speed = Global.speed * 3/4
	#print(Input.is_action_pressed("move_up"))
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
		up_pressed_time += delta
	else: up_pressed_time = 0
	if Input.is_action_pressed("move_down"):
		velocity.y += delta
		down_pressed_time += delta
		print(down_pressed_time)
	else: down_pressed_time = 0
	move_speed = speed * clamp((max(up_pressed_time,down_pressed_time) / (.1 * speed / Global.base_speed)) , 0 , 1 )
	if velocity.length() > 0:
		velocity = velocity.normalized() * move_speed
	position += velocity * delta
	position = position.clamp(Vector2(paddle_width,paddle_height), screen_size - Vector2(paddle_width,paddle_height))


func _on_area_entered(area: Area2D) -> void:
	pass
