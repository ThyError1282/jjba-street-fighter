extends Label

func _ready() -> void:
	# Listen for score changes from Global
	Global.score_changed.connect(update_score)
	# Set initial score
	text = "Score: %d" % Global.score

func update_score(new_score: int) -> void:
	text = "Score: %d" % new_score
