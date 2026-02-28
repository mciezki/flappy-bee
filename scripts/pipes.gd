class_name Pipes
extends StaticBody2D

@onready var score_sfx: AudioStreamPlayer2D = $scoreSfx


func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()

func _on_crossing_point_body_entered(_body: Node2D) -> void:
	if !Main.is_first_game:
		score_sfx.play()
		Main.add_to_score()
