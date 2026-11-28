extends Control

@onready var difficultyButton = %"Difficulty Button"

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	if (difficultyButton.selected == 0):
		Global.acc = 50
		Global.computerDelay = 5
	elif (difficultyButton.selected == 1):
		Global.acc = 100
		Global.computerDelay = 4
	elif (difficultyButton.selected == 2):
		Global.acc = 150
		Global.computerDelay = 3
	else:
		Global.acc = 200
		Global.computerDelay = 1
	# changing ball acceleration and computer paddle delay to make the game
	# easier or harder depending on the selected difficulty
	
func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")
