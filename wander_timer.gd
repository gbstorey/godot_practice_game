extends Timer

func _on_goal_area_entered(area: Area2D) -> void:
	if area.is_in_group("Player"):
		start()
