extends CharacterBody2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("player"):
		body.stun = true
		body.dirr = Input.get_vector("right","left","down","up")
		await get_tree().create_timer(3).timeout
		body.stun = false
		queue_free()
