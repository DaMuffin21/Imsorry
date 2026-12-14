extends AudioStreamPlayer
const MAIN = preload("uid://nl5s306wiauc")
var music = [preload("uid://nl5s306wiauc"),preload("uid://b6s7k1ybf6oo0"),preload("uid://ba1r5h8fyaptv"),preload("uid://cputgc3dg7dkx"),preload("uid://5kk3ko2xl4kc")]
func _ready() -> void:
	pass
func _physics_process(delta: float) -> void:
	if Cranked.cranklvl <= 8 and Cranked.start:
		stream = music[2]
		play()
	elif Cranked.cranklvl >= 9 and Cranked.start:
		stream = music[1]
		play()
	
	
