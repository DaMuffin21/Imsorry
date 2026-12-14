extends CharacterBody2D
@onready var player: CharacterBody2D = $"../CharacterBody2D"
var health = 20
@onready var bulletspawn: Node2D = $bulletpivot/bulletspawn
@onready var timer: Timer = $Timer
@onready var world: Node2D = $"."
var ahhh:Vector2
@onready var bulletpivot: Node2D = $bulletpivot
var safedist = 200
var speed = 200
@onready var label: Label = $Label

func _ready() -> void:
	timer.start()
	timer.autostart = true
func _physics_process(delta: float) -> void:
	label.text = str(health)
	dead()
	ahhh = bulletspawn.global_position 
	bulletpivot.look_at(player.global_position)
	if global_position.distance_to(player.global_position) > safedist:
		var direc = global_position.direction_to(player.global_position)
		velocity.x = move_toward(velocity.x,speed * direc.x, 30)
		velocity.y = move_toward(velocity.y,speed * direc.y, 30)
	if global_position.distance_to(player.global_position) < safedist:
		var direc = global_position.direction_to(player.global_position) * -1
		velocity.x = move_toward(velocity.x,speed * direc.x, 30)
		velocity.y = move_toward(velocity.y,speed * direc.y, 30)
	move_and_slide()
func dead():
	if health <= 0:
		Cranked.enemies -= 1
		queue_free()
func take_dmg(dmg):
	health -= dmg
func enemy():
	pass


func _on_timer_timeout() -> void:
	const BULLET = preload("uid://byodosnlewuxk")
	var bullett = BULLET.instantiate()
	
	bullett.global_rotation = bulletspawn.global_rotation
	world.add_child(bullett)
	bullett.global_position.x = bulletspawn.global_position.x
	bullett.global_position.y = bulletspawn.global_position.y

	
