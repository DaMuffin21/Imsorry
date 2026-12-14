extends CharacterBody2D
var boddy
var victim = false
func _physics_process(delta: float) -> void:
	if victim and boddy != null:
		boddy.take_dmg(0.01)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("take_dmg"):
		boddy = body
		victim = true
		await  get_tree().create_timer(1).timeout
		boddy = null
		victim = false
		queue_free()
		body.health = move_toward(body.health,body.health - 10,0.5)
