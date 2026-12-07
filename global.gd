extends Node


#region Variables
## Paddle height in pixels (relative)
var paddle_height: int = 88
## Paddle width in pixels (relative)
var paddle_width: int = 16
## Paddle speed
var base_speed: int = 1000 # Base speed
var speed: int = base_speed

var cheers: bool = false

var player_score: int
var cpu_score: int
var rounds_played: int
#endregion


#region Functions
# randint is not in use but I am keeping it just in case.
## Plays a sound from the chosen sound player
func emit_sound(emitter, stream) -> void:
	emitter.stream = load(stream)
	emitter.play()
	
## Returns a value between min and max, inclusive.
func randint(min: int, max: int) -> int:  
	return (randi() % (max + 1)) + min

func scene(target): # Scene change function
	var scene_path
	if "res://scenes/" not in target: # Convenience
		scene_path = "res://scenes/" + target
	if ".tscn" not in scene_path: # Convenience
		scene_path += ".tscn"
	await get_tree().process_frame # Wait for collision
	get_tree().change_scene_to_file(scene_path)
#endregion
