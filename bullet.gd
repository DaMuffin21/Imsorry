extends CharacterBody2D
var dmg = 5 * Cranked.enemydmgmulti
var gotem = false
@onready var player: CharacterBody2D = $"../CharacterBody2D"
var boddy
var vec = Vector2(1,1)
func flip():
	vec *= -1
	$Area2D.collision_layer = 1
	$Area2D.collision_mask = 1
func _physics_process(delta: float) -> void:
	
	if gotem:
		if boddy == player:
			boddy.dirr = boddy.global_position.direction_to(global_position)
	var direc = Vector2.RIGHT.rotated(rotation)
	velocity = direc * 700 * vec
	move_and_slide()
func projectile():
	pass
func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body.has_method("take_dmg") and self != null:
		body.take_dmg(dmg)
		boddy = body
		gotem = true
		if Cranked.cranklvl <= 8 and Cranked.cranklvl > 4:
			if body.has_method("player"):
				body.dirr = body.global_position.direction_to(global_position)
				body.stun = true
				body.velocity += Vector2(600,600)
				body.collision.disabled = true
				await get_tree().create_timer(0.5).timeout
				body.collision.disabled = false
				gotem = false
				body.stun = false
				if body.stun == false:
					queue_free()
		
		await await get_tree().create_timer(5).timeout
