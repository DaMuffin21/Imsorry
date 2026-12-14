extends CharacterBody2D
@onready var pivotpoint: Node2D = $Pivotpoint
var speed = 300
var pivotspeed = 450
const TRAP_1 = preload("uid://dk3gdrraj3ejv")
const TRAP_2 = preload("uid://bh6i4o6o2mbih")
const TRAP_3 = preload("uid://bw6onrbw0txit")
var health = 60
@onready var collision: CollisionShape2D = $CollisionShape2D
@onready var player: CharacterBody2D = $"../CharacterBody2D"
var dir = Vector2(0,0)
@onready var label: Label = $Label

var traps = [TRAP_1,TRAP_2,TRAP_3]
func _physics_process(delta: float) -> void:
	label.text = str(health)
	velocity.x = move_toward(velocity.x,dir.x * speed,5)
	velocity.y = move_toward(velocity.y,dir.y * speed,5)
	dead()
	move_and_slide()


func _on_timer_timeout() -> void:
	
	
	var point = player.global_position + Vector2(randi_range(-400,400),randi_range(-300,300))
	dir = global_position.direction_to(point)


func _on_trap_time_timeout() -> void:
	var trap = traps[randi_range(0,2)].instantiate()
	trap.global_position = global_position
	$"..".add_child(trap)
func dead():
	if health <= 0:
		Cranked.enemies -= 1
		queue_free()
func take_dmg(dmg):
	health -= dmg
func enemy():
	pass
