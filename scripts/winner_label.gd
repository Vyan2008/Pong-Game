extends Label

func _ready() -> void:
	position = Vector2(576, 324) - size / 2
	# centers the label on the screen no matter how long the text is
	text = ""

func _process(delta: float) -> void:
	if (Global.playerWon == true):
		text = "Player Wins! Press M for Menu."
		position = Vector2(576, 324) - size / 2
	else:
		text = "Computer Wins! Press M for Menu."
		position = Vector2(576, 324) - size / 2
	# updates winner label to accurately display who won
	if (Input.is_action_just_pressed("ui_menu")):
		get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
