extends Control

@onready var player_bar: TextureProgressBar = $PlayerHealth
@onready var enemy_bar: TextureProgressBar = $EnemyHealth
@onready var score_label: Label = $Label

func _ready() -> void:
	# Connect to Global signals
	Global.health_changed.connect(_on_health_changed)
	Global.score_changed.connect(_on_score_changed)

	# Initialize values
	player_bar.max_value = 100
	player_bar.value = Global.player_health

	enemy_bar.max_value = 100
	enemy_bar.value = Global.enemy_health

	score_label.text = "Score: %d" % Global.score

func _on_health_changed(character: String, new_value: int) -> void:
	if character == "player":
		player_bar.value = new_value
	elif character == "enemy":
		enemy_bar.value = new_value

func _on_score_changed(new_score: int) -> void:
	score_label.text = "Score: %d" % new_score
