extends Node2D
@onready var player: CharacterBody2D = $"../CharacterBody2D"
func _physics_process(delta: float) -> void:
	look_at(get_global_mouse_position())
	
