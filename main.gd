extends Node2D

const dist = 1000 #1000

var circle = preload("res://circle.tscn")
var cirBlack = preload("res://circles/cirBlack.tscn")
var cirBlue = preload("res://circles/cirBlue.tscn")
var cirCyan = preload("res://circles/cirCyan.tscn")
var cirGreen = preload("res://circles/cirGreen.tscn")
var cirOrange = preload("res://circles/cirOrange.tscn")
var cirPurple = preload("res://circles/cirPurple.tscn")
var cirRed = preload("res://circles/cirRed.tscn")
var cirWhite = preload("res://circles/cirWhite.tscn")
var cirYellow = preload("res://circles/cirYellow.tscn")
var wall = preload("res://wall.tscn")
var lifeline = preload("res://lifeline.tscn")

var mouseon
var count = 0

func _ready():
	$gui/items.hide()
	for i in int(dist*100/1000):#40
		spawncirc(Vector2(randf_range(-dist*5,dist*5),\
		randf_range(-dist*5,dist*5)))
	for i in int(dist*160/1000):
		var Wall = wall.instantiate()
		if randf()>0.5:
			Wall.mode = 1
		$walls.add_child(Wall)
		Wall.position = Vector2(randf_range(-dist*7,dist*7),\
		randf_range(-dist*7,dist*7))
	$spawntimer.wait_time = randf_range(1,6)
	$spawntimer.start()

func _process(delta):
	
	$gui/generalinfo/time.text = "Circles: "+str($circles.get_child_count())+"     Day "+\
	str(int((count/24/60)+1))+"     "+\
	str(int((count/60)%24))+":"+str(count%60)
	
	if Input.is_action_just_pressed("ui_accept"):
		var found = false
		for cir in $circles.get_children():
			if cir.mouseon == true:
				mouseon = cir
				found = true
				$gui/items.show()
		if !found:
			mouseon = null
			$gui/items.hide()
	
	if Input.is_action_just_pressed("e"):
			spawncirc(get_global_mouse_position())
	
	if Input.is_action_just_pressed("j"):
		for i in range(10):
			spawncirc(get_global_mouse_position())
	
	if Input.is_action_just_pressed("f"):
			spawncirc(get_global_mouse_position(),true)
	
	if mouseon != null:
		var insightnames = []
		for cir in mouseon.insight:
			if is_instance_valid(cir):
				insightnames.append(cir.dname)
		var hidnames = []
		for cir in mouseon.hid:
			hidnames.append(cir.dname)
		var teamnames = []
		if mouseon.teamlead != null:
			for cir in mouseon.teamlead.team:
				teamnames.append(cir.dname)
		$gui/items/info.text = \
		"Name: "+mouseon.dname+\
		"\nLevel: "+str(mouseon.level)+" ("+str(snapped(mouseon.xp,1))+"/"+str(snapped(mouseon.xpcap,1))+")"+\
		"\nSize: "+str(snapped(mouseon.size,0.01))+\
		"\nHealth: "+str(snapped(mouseon.hp,0.01))+"/"+str(snapped(mouseon.maxhp,0.01))+\
		"\nSpeed: "+str(snapped(mouseon.spd,0.01))+\
		"\nAttack Speed: "+str(snapped(1/mouseon.shootspd,0.01))+\
		"\nAccuracy: "+str(snapped(1/mouseon.acc,0.01))+\
		"\nStrength: "+str(snapped(mouseon.str,0.01))+\
		"\nCourage: "+str(snapped(mouseon.courage,0.01))+\
		"\nOrientation: "+str(snapped(mouseon.ori,0.01))+\
		"\nPower: "+str(snapped(mouseon.power,0.01))+\
		"\nEnemies in Sight: "+str(insightnames)+\
		"\nHidden in Sight: "+str(hidnames)+\
		"\nTeam Captain: "
		$gui/items/info.text += (str(mouseon.teamlead.dname)) if mouseon.teamlead != null else "None"
		$gui/items/info.text += "\nTeam: "+str(teamnames)
		
		$player.position = mouseon.position
		
		if Input.is_action_pressed("q"):
			mouseon.rotationTo = (get_global_mouse_position() - mouseon.position).angle()
		
		if Input.is_action_just_pressed("t"):
			mouseon.takedmg(mouseon.hp,mouseon)
		
		if Input.is_action_just_pressed("r"):
			mouseon.position = get_global_mouse_position()
			
		if Input.is_action_just_pressed("`"):
			mouseon.gainxp(mouseon.xpcap*100)
	
	queue_redraw()

func _draw():
	for i in 11:
		draw_line(Vector2(dist*i,0)-Vector2(dist*5,dist*5),\
		Vector2(dist*i,dist*10)-Vector2(dist*5,dist*5),Color(0,0,0,0.5),5)
		if i == 10:
			continue
		for j in 6:
			draw_line(Vector2(dist*j/6,0)-Vector2(dist*5,dist*5)+Vector2(dist*i,0),\
			Vector2(dist*j/6,dist*10)-Vector2(dist*5,dist*5)+Vector2(dist*i,0),Color(0,0,0,0.2),2)
	for i in 11:
		draw_line(Vector2(0,dist*i)-Vector2(dist*5,dist*5),\
		Vector2(dist*10,dist*i)-Vector2(dist*5,dist*5),Color(0,0,0,0.5),5)
		if i == 10:
			continue
		for j in 6:
			draw_line(Vector2(0,dist*j/6)-Vector2(dist*5,dist*5)+Vector2(0,dist*i),\
			Vector2(dist*10,dist*j/6)-Vector2(dist*5,dist*5)+Vector2(0,dist*i),Color(0,0,0,0.2),2)
	for cir in $circles.get_children():
		if cir.teamlead == cir:
			draw_circle(Vector2(cir.position.x,cir.position.y-(cir.scale.y*10)-40),6,Color.YELLOW)
			draw_circle(Vector2(cir.position.x,cir.position.y+(cir.scale.y*10)+40),6,Color.YELLOW)
			for teammate in cir.team:
				draw_line(cir.position,teammate.position,Color(0.5,0.5,0.5,0.4),4)
		draw_circle(cir.position,30*cir.size,Color.BISQUE+cir.colorvar)
		if !cir.zombie:
			draw_arc(cir.position,30*cir.size,2*PI*(cir.hp/cir.maxhp),0,30,Global.colors[cir.vari],6)
		else:
			draw_arc(cir.position,30*cir.size,2*PI*(cir.hp/cir.maxhp),0,30,Global.colors[10],6)
	for cir in $bullets.get_children():
		draw_circle(cir.position,10*cir.scale.x,Color8(110,110,110)+cir.colorvar)
	draw_arc(Vector2.ZERO,dist*10,0,2*PI,50,Color.BLACK,20)

func _on_spawntimer_timeout():
	spawncirc(Vector2(randf_range(-dist*5,dist*5),\
		randf_range(-dist*5,dist*5)))
	$spawntimer.wait_time = randf_range(0.5,2)#1,6
	$spawntimer.start()

func spawncirc(pos,sameteam = false):
	var Circ = findcirctype()
	Circ.position = pos
	
	if sameteam:
		Circ.ori = 0.1
	$circles.add_child(Circ)

func findcirctype():
	var rand = snapped((randf()*100),0.5)
	if rand > 50:#gray
		return circle.instantiate()
	elif rand > 42:#green 1
		return cirGreen.instantiate()
	elif rand > 34:#yellow 2
		return cirYellow.instantiate()
	elif rand > 26:#red 3
		return cirRed.instantiate()
	elif rand > 18:#blue 4
		return cirBlue.instantiate()
	elif rand > 12:#white 5
		return cirWhite.instantiate()
	elif rand > 6:#orange 6
		return cirOrange.instantiate()
	elif rand > 3.5:#purple 7
		return cirPurple.instantiate()
	elif rand > 1:#cyan 8
		return cirCyan.instantiate()
	elif rand >= 0:#black 9
		return cirBlack.instantiate()

func spawnlifeline(origin,destin,amt):
	var line = lifeline.instantiate()
	line.position = origin.position
	line.ownr = destin
	line.healamt = amt
	call_deferred("add_child",line)

func _on_count_timeout():
	count+=1
	$gui.updateleaderboard()
