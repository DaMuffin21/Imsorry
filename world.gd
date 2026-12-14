extends Node2D
const FOLLOWER = preload("uid://csgxgucpivf5r")
const S_HOOTER = preload("uid://cib0btq6xt74x")
const TERRORIST = preload("uid://gihprrommyij")
const TRAPPER = preload("uid://c3vv1rhr0w33b")
const BRICKWALL = preload("uid://dj4f52qa73ddd")

const CRANK = preload("uid://c4xh1nhxk5l8u")
@onready var enemy_count: Label = $CharacterBody2D/Camera2D2/EnemyCount
@onready var player: CharacterBody2D = $CharacterBody2D

var enemy_number = Cranked.enemy_no
var enemies = Cranked.enemies


 
func _ready() -> void:
	
	Cranked.newwave = false
	var crank = CRANK.instantiate()
	add_child(crank)
	crank.global_position = Vector2(player.global_position.x-576,player.global_position.y-324)
	
func _physics_process(delta: float) -> void:
	
	
	
	
	if Cranked.no == 1:
		Cranked.enemies = enemies
	enemy_count.text = str(Cranked.enemies)
	
	
	
		
	

	
	
func aghaha():
	print("IMsignal")

func _on_spawn_timer_timeout() -> void:
	
			
	
	if Cranked.cranked:
		enemy_number = Cranked.enemy_no
		
		if enemy_number < Cranked.trapperthres and Cranked.waveno >= 4 and enemy_number > 0:
			var trapp = TRAPPER.instantiate()
			trapp.global_position = global_position
		
			add_child(trapp)
			Cranked.enemy_no -= 1
			Cranked.enemies += 1
			Cranked.enemytotal += 1
		elif enemy_number < Cranked.terroristthres and Cranked.waveno >= 3 and enemy_number > 0:
			var boom = TERRORIST.instantiate()
			boom.global_position = global_position
			add_child(boom)
			Cranked.enemy_no -= 1
			Cranked.enemies += 1
			Cranked.enemytotal += 1
		elif enemy_number < Cranked.wallthres and enemy_number > 0:
			var wall = BRICKWALL.instantiate()
			wall.global_position = player.global_position - Vector2(0,900)
			add_child(wall)
			Cranked.enemy_no -= 1
			Cranked.enemies += 1
			Cranked.enemytotal += 1
			if Cranked.cranklvl >= 9:
				var wall2= BRICKWALL.instantiate()
				var wall3= BRICKWALL.instantiate()
				var wall4= BRICKWALL.instantiate()
				wall2.global_position = player.global_position + Vector2(0,900)
				wall3.global_position = player.global_position - Vector2(900,0)
				wall4.global_position = player.global_position + Vector2(900,0)
				wall2.global_rotation_degrees = 180
				wall3.global_rotation_degrees = 270
				wall4.global_rotation_degrees = -90
				add_child(wall2)
				add_child(wall3)
				add_child(wall4)
				Cranked.enemy_no -= 3
				Cranked.enemies += 3
				Cranked.enemytotal += 3
		elif enemy_number <= Cranked.shooterthres and enemy_number > 0 and Cranked.waveno >= 2:
			
			var shooter = S_HOOTER.instantiate()
			shooter.global_position = global_position
			add_child(shooter)
			Cranked.enemy_no -= 1
			Cranked.enemies += 1
			Cranked.enemytotal += 1
		
		elif enemy_number > Cranked.followerthres:
			var follower = FOLLOWER.instantiate()
			follower.global_position = global_position
			add_child(follower)
			Cranked.enemy_no -= 1
			Cranked.enemies += 1
			Cranked.enemytotal += 1
			 



	


func _on_wavedone() -> void:
	if Cranked.done:
		
		Cranked.waveno += 1
		Cranked.done = false
		get_tree().reload_current_scene()
