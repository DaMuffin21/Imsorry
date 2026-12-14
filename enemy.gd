extends CharacterBody2D
@onready var sprite: Sprite2D = $Sprite2D
var health = 40
var speed = 300
@onready var player: CharacterBody2D = $"../CharacterBody2D"

@onready var p_layer: CharacterBody2D = $"."
var candash = true
var dmg = 5 * Cranked.enemydmgmulti
var knockbackdmg = 7
var knocked = false
var knockdir = Vector2(0,0)
@onready var label: Label = $Label

func _physics_process(delta: float) -> void:
	label.text = str(health)
	var dir = global_position.direction_to(player.global_position)
	
	velocity.y = move_toward(velocity.y,dir.y * speed,10)
	velocity.x = move_toward(velocity.x,dir.x * speed,10)
	if global_position.distance_to(player.global_position) < 250 and candash and Cranked.cranklvl > 4:
		sprite.modulate.b = 1
		

		velocity += 600 * dir
		
		
		candash = false
		await get_tree().create_timer(0.6).timeout
		sprite.modulate.b = 0
		await get_tree().create_timer(4).timeout
		
		candash = true
	move_and_slide()
	dead()
func dead():
	if health <= 0 and knocked == false:
		Cranked.enemies -= 1
		queue_free()
func take_dmg(dmg):
	health -= dmg
func knockback(dir):
	knockdir = dir
	knocked = true
	
	velocity = dir * 1000
	await get_tree().create_timer(0.5).timeout
	knocked = false
func enemy():
	pass


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.has_method("take_dmg") and body.has_method("player"):
		
		body.take_dmg(dmg)
	if knocked and body.has_method("take_dmg") and has_method("enemy"):
		body.take_dmg(knockbackdmg)
		if body.has_method("knockback"):
				body.knockback(knockdir)
	
