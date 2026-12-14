extends Control
var dashupgrade = 1
var moremoney = 2 
var dashatkupgr = 3
var parryupgra = 4
var healthupgr = 5
var speedupgr= 6 
var dmgupgr = 7
var upgr = [dashupgrade,moremoney,parryupgra,healthupgr,speedupgr,dmgupgr]
var buttons = [$Button,$Button2,$Button3]
func _ready() -> void:
	for i in buttons:
		var upgrno = randi_range(1,7)
	
		
