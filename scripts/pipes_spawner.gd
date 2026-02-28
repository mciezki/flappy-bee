extends Marker2D
@export var pipes_scene: PackedScene
@export var player_node: CharacterBody2D
@export var spawn_offset_x: float = 1152.0
@onready var timer: Timer = $Timer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.one_shot = true
	global_position.y = player_node.global_position.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if player_node:
		global_position.x = player_node.global_position.x + spawn_offset_x


func _on_timer_timeout() -> void:
	if pipes_scene:
		spawn_pipes()
			
		timer.start()


func spawn_pipes() -> void:
	if Main.is_first_game:
		return 
		
	var pipes = pipes_scene.instantiate()
	pipes.global_position = global_position
	pipes.position.y = randf_range(-150, 200)
	
	get_parent().call_deferred("add_child", pipes)
	
	
