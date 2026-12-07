extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_area_entered(area: Area2D) -> void:
	Global.cheers = true
	print("Hit! CPU Score: ", Global.cpu_score)
	#SignalBus.score_changed.emit()
	Global.cpu_score += 1
	Global.scene("game")
