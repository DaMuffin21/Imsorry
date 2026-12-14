extends AnimatableBody2D
var targetpos = global_position + Vector2(0000,10000)

func _ready() -> void:
	$Timer.start()
func _physics_process(delta: float) -> void:
	var tween = create_tween()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(self,"global_position",targetpos,10)
	print(global_rotation_degrees)
	if global_rotation_degrees == 0:
		targetpos = global_position + Vector2(0000,10000)
		
	if global_rotation_degrees == 90:
		targetpos = global_position + Vector2(-10000,0)
	if round(global_rotation_degrees * -1) == 180:
		targetpos = global_position + Vector2(0000,-10000)
	if global_rotation_degrees == -90:
		targetpos = global_position + Vector2(10000,0)
		
	var direc = Vector2.RIGHT.rotated(rotation)
	print(direc)
	
		
	
	
	
	
	
	


func _on_timer_timeout() -> void:
	Cranked.enemies -= 1
	queue_free()
