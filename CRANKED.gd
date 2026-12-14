extends Node
var cranklvl = 0
var enemy_no = 2 * cranklvl
var followerthres = round(enemy_no * 1)
var shooterthres = round(enemy_no * 0.6)
var terroristthres = round(enemy_no * 0.9)
var trapperthres = round(enemy_no * 0.95)
var wallthres = round(enemy_no * 0.7)
var cranked = false
var no = 1
var waveno = 1
var enemies = 0
var enemytotal = 0
var done = false
var total = 0
var newwave = false
var started = false
var waveisdone = false
var maxwave
var enemydmgmulti = 1
var lvldone = false
var start = false
func _process(delta: float) -> void:
	
	if waveno == maxwave and enemies <= 1:
		lvldone = true
		print("Congratulations")
	if enemies > 1 and started:
		waveisdone = true
	if waveisdone and enemies <= 0:
		done = true
	if enemies <= 0 and done and lvldone == false:
		reset()
	if cranked and no == 1 or waveno > 1 and no == 1:
		
		enemy_no = 5 * cranklvl * waveno * 0.75
		total = round(enemy_no)
		followerthres = round(enemy_no * 0.6)
		shooterthres = round(enemy_no * 0.6)
		terroristthres = round(enemy_no * 0.9)
		trapperthres = round(enemy_no * 0.95)
		wallthres = round(enemy_no * 0.7)
		no -= 1
		if cranklvl <= 4:
			maxwave = 3
		elif cranklvl <= 8:
			maxwave = 7
		elif  cranklvl >= 9 and cranklvl < 11:
			
			maxwave = 10
		elif cranklvl == 11:
			maxwave = 11
		started = true
		start = true
		await  get_tree().create_timer(0.1).timeout
		start = false
func reset():
	
	no = 1
	waveno += 1
	enemies = 0
	enemytotal = 0
	done = false
	total = 0
	newwave = false
	started = false
	waveisdone = false
	print(waveno)
	get_tree().reload_current_scene()
