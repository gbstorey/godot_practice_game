extends Node2D
## Loads a 2D sprite with a circular collision shape. 
## You define position and sprite path.

@export var velocity_max = 100.0
@export var velocity_min = 75.0
@export var starting_position_drift = 200
@export var game_boundary = Vector2(100, 100)
var velocity

func _ready() -> void:
	randomize_position()	
	randomize_velocity()
	
func _process(delta: float) -> void:
	var old_x = position.x
	var old_y = position.y
	var new_x = old_x + velocity.x * delta
	var new_y = old_y + velocity.y * delta
	position = Vector2(new_x, new_y)
	position = position.clamp(Vector2.ZERO + game_boundary,
	 Global.window_size - game_boundary)
	
func randomize_position() -> void:
	var drift_x = Global.window_size.x / 2 - starting_position_drift
	var drift_y = Global.window_size.y / 2 - starting_position_drift
	var pos_x = randf_range(drift_x, Global.window_size.x - drift_x)
	var pos_y = randf_range(drift_y, Global.window_size.y - drift_y)
	position = Vector2(pos_x, pos_y)
	
func randomize_velocity() -> void:
	var dx = randf_range(velocity_min, velocity_max) * _random_sign()
	var dy = randf_range(velocity_min, velocity_max) * _random_sign()
	velocity = Vector2(dx, dy)

func _on_timer_timeout() -> void:
	randomize_velocity()

func _on_area_entered(area: Area2D) -> void:
	print("Goal body entered")
	if area.is_in_group("Player"):
		randomize_position()
		randomize_velocity()
		print(position, rotation, velocity)
		
		
func _random_sign() -> float:
	var random_num = randf_range(0, 1)
	if random_num <= 0.5:
		return -1
	return 1
