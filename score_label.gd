extends RichTextLabel

func update_score_label(score: int) -> void:
	text = "Score: %d" % [score]
