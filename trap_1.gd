extends CharacterBody2D
var trapped = true
var boddy
func _physics_process(delta: float) -> void:
	
		_on_area_2d_body_entered(boddy)
	

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body != null:
		if body.has_method("player"):
			boddy = body
			
			body.stunpull = 500
			body.dirr = body.global_position.direction_to(global_position)
			body.stun = true
			body.speed = 3000
			await get_tree().create_timer(2).timeout
			body.stun = false
			await get_tree().create_timer(0.5).timeout
			queue_free()


func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.has_method("player"):
		boddy = null
