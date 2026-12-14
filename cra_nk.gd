extends Control
@onready var cranklvls:Array[Button] = [$"1",$"2",$"3",$"4",$"5",$"6",$"7",$"8",$"9",$"10",$"11"]
@onready var _1: Button = $"1"
var lvl = 1
var crank:Signal
var nobutton = 0
func _physics_process(delta: float) -> void:
	cranklvls.any(set_cranklvl)
	
	
	
	var tween = create_tween()
	
	if Cranked.cranked == false:
		tween.tween_property(cranklvls[nobutton],"modulate",Color(1,0,0,1),0.5)
	if modulate.a == 1 or nobutton <= 10: 
		if nobutton <= 10.9:
			nobutton += 0.1
		
		
func set_cranklvl(button):
	for i in cranklvls:
		if i.button_pressed == true:
			
			Cranked.cranklvl = int(i.name)
			Cranked.cranked = true
			
			crank.emit()
			var tween = create_tween()
			await tween.tween_property(self,"modulate",Color(1,0,0,0),0.5).finished
			visible = false
	pass		
