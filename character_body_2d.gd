extends CharacterBody2D
var speed = 700
var dash_speed = 1500
var health = 200
var dmg = 20
var stunpull = 300
var atkkin = false
@onready var collision: CollisionShape2D = $CollisionShape2D
var isatkin = false
var dirr
var stun = false
var stunspeed = 400
var parry = true
@onready var label: Label = $Label

func player():
	pass
func _physics_process(delta: float) -> void:
	label.text = str(health)
	if Input.is_action_just_pressed("atk") and atkkin == false:
		atkkin = true
		
		await get_tree().create_timer(0.3).timeout
		atkkin = false
	var dir = Input.get_vector("left","right","up","down")
	if atkkin:
		
		$Node2D/Area2D/CollisionShape2D.disabled = false
	else:
		$Node2D/Area2D/CollisionShape2D.disabled = true

	if stun:
		dir.x = move_toward(dir.x,dirr.x,0.7)
		dir.y = move_toward(dir.y,dirr.y,1)
		
		velocity.x = move_toward(velocity.x,dirr.x * stunspeed,30)
		velocity.y = move_toward(velocity.y,dirr.y * stunspeed,30)
	else:
		dir = Input.get_vector("left","right","up","down")
		speed = 700
	velocity.x = move_toward(velocity.x,speed * dir.x,35)
	velocity.y = move_toward(velocity.y,speed * dir.y,35)
	if Input.is_action_just_pressed("dash"):
		velocity.x = move_toward(velocity.x,dash_speed * dir.x,dash_speed)
		velocity.y = move_toward(velocity.y,dash_speed * dir.y,dash_speed)
		$CollisionShape2D.disabled = true
		$Node2D/Area2D/CollisionShape2D/Sprite2D2.modulate =Color(0,0,0,1)
		await get_tree().create_timer(1).timeout
		$CollisionShape2D.disabled = false
		$Node2D/Area2D/CollisionShape2D/Sprite2D22.modulate =Color(1,1,1,1)
	move_and_slide()
func take_dmg(dmg):
	health -= dmg


func _on_area_2d_body_entered(body: Node2D) -> void:
		if body.has_method("flip") and parry:
			parry = false
			print("AUJHJHj")
			body.flip()
			await get_tree().create_timer(1.5).timeout
			parry = true
		if is_instance_valid(body):
			if body.has_method("take_dmg") and body.has_method("enemy"):
				body.take_dmg(dmg)
				if body.has_method("knockback"):
					body.knockback(body.global_position.direction_to(get_global_mouse_position()))
			
	
