extends CanvasLayer
@onready var points: Label = $Points
@onready var retry_container: Control = $RetryContainer
@onready var main_menu: Control = $MainMenu
@onready var best_score: Label = $RetryContainer/BestScore
@onready var current_score: Label = $RetryContainer/CurrentScore


func _ready() -> void:
	Main.game_started.connect(_on_game_started)
	Main.game_ended.connect(_on_game_ended)
	Main.score_updated.connect(_on_score_updated)
	
	if Main.is_first_game:
		points.hide()
		retry_container.hide()
		main_menu.show()
	else:
		main_menu.hide()
		retry_container.hide()
		points.show() 
		points.text = str(Main.CROSSED_PIPES)



func _on_game_started() -> void:
	main_menu.hide()
	retry_container.hide()
	points.show()

func _on_game_ended() -> void:
	best_score.text = "Best: " + str(Main.BEST_SCORE)
	current_score.text = "Current: " + str(Main.CROSSED_PIPES)
	points.hide()
	retry_container.show()

func _on_score_updated() -> void:
	if !Main.is_first_game:
		points.text = str(Main.CROSSED_PIPES)


func _on_button_pressed() -> void:
	Main.retry_game()


func _on_start_button_pressed() -> void:
	Main.start_new_game()
