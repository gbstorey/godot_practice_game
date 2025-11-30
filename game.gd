extends Node2D

var goal_scene = preload("res://goal.tscn").instantiate()
var score = 0

func _ready() -> void:
	add_child(goal_scene)

func _check_collided_with_goal(area: Area2D) -> void:
	if area.is_in_group("Goals"):
		print("Player body entered")
		score += 1
		$ScoreLabel.update_score_label(score)

func _on_player_area_entered(area: Area2D) -> void:
	_check_collided_with_goal(area)
