extends Node

signal game_started
signal game_ended
signal score_updated 

const SAVE_FILE_PATH = "user://highscore.save"

var CROSSED_PIPES := 0
var BEST_SCORE := 0
var is_game_running := true
var is_first_game := true

func _ready() -> void:
	load_best_score()

func save_best_score() -> void:
	var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.WRITE)
	file.store_var(BEST_SCORE)
	
func load_best_score() -> void:
	if FileAccess.file_exists(SAVE_FILE_PATH):
		var file = FileAccess.open(SAVE_FILE_PATH, FileAccess.READ)
		BEST_SCORE = file.get_var()
	else:
		BEST_SCORE = 0

func add_to_score() -> void:
	CROSSED_PIPES += 1
	score_updated.emit()

func start_new_game() -> void:
	is_game_running = true
	is_first_game = false
	CROSSED_PIPES = 0 
	
	game_started.emit()
	score_updated.emit()
	
func retry_game() -> void:
	get_tree().reload_current_scene()
	start_new_game() 
	
func game_over() -> void:
	is_game_running = false
	
	if CROSSED_PIPES > BEST_SCORE:
		BEST_SCORE = CROSSED_PIPES
		save_best_score()
	
	game_ended.emit()
