class_name circle extends CharacterBody2D

var Bullet = preload("res://bullet.tscn")

var insight = []
var hid = []
var mode = "chill" #chill, engage, run
var walking = true
var colorvar = Color(0,0,0)
var rotationTo = 0
var strafevel = Vector2.ZERO
var mouseon = false

var dname = "John"

var level = 1
var xp = 0
var ttlxp = 0
var xpcap = 5
var size = 1
var str = 1
var hp = 50
var maxhp = hp
var spd = 100
var shootspd = 1
var bulspd = 1
var acc = 1
var accboost = 1
var power = 0
var ori = 0.5#orientation, leftist, rightist, or neutral
var courage = 0.5# more courage, less dodging, more accurate, slower
var shiv = 0 #shivering factor

var team = []
var teamlead

var vari = 0 #variants (border)
var zombie = false

func _ready():
	$walktimer.wait_time = randf_range(1,4)
	$walktimer.start()
	$animation.speed_scale = 1/shootspd
	$barrel.texture.gradient.colors[0]+=colorvar
	$name.self_modulate += colorvar + Color8(20,20,20)
	rotation = randf_range(0,2*PI)
	rotationTo=rotation
	size = randf_range(0.9,1.1)
	shootspd = randf_range(0.8,1.2)
	str=(str/shootspd/2)+0.5
	hp*=size
	maxhp = hp
	spd /= size
	dname = Global.getname()
	colorvar = Color8(randi_range(-60,60),randi_range(-60,60),randi_range(-60,60))
	xpcap = randf_range(4,6)
	ori = randf()
	courage = randf()
	scale *= size
	vari = 0

func _physics_process(delta):
	$name.rotation = 2*PI-rotation
	$name.text = dname + " ("+str(level)+")"
	
	if teamlead != null && teamlead.vari == 6:
		accboost = 0.8
	else:
		accboost = 1
	acc = PI/22*(3/(2.5+courage))*((-0.1*pow(level-1,0.5))+1)*accboost
	
	power = \
	(20*(maxhp/50))+\
	(20*(size))+\
	(20*(spd/100))+\
	(20*(str))+\
	(20*(1/shootspd))
	
	for ray in $rays.get_children():
		if ray.is_colliding():
			rotationTo -= ray.target_position.angle()*0.1
	
	for cir in hid:
		$collideray.rotation = 2*PI - rotation
		$collideray.target_position = (cir.position - position)*10
		if $collideray.get_collider() == cir:
			hid.erase(cir)
			
			if teamlead == null:#if you're alone
				if cir.teamlead == null:#if you're both alone
					checkforcreateteam(cir)
				else:#if they're not alone
					fight(cir)
			else:#if you're in a team
				if cir.teamlead == null:#if they're alone but you're in a team
					fight(cir)
					teamlead.checkforjointeam(cir)
				else:#if you both are in a team
					if teamlead != cir.teamlead:#fight if teamleads are diff
						fight(cir)
	
	if walking:
		velocity = Vector2(cos(rotation),sin(rotation))*spd*0.8
	elif mode == "engage":
		velocity = strafevel*3/(2.5+courage)
	else:
		velocity = Vector2.ZERO
	
	if mode == "chill":
		if !zombie:
			hp += maxhp*0.0004
		if teamlead != self && teamlead != null && (teamlead.position-position).length() >= 500:
			rotationTo = (teamlead.position - position).angle()
			velocity = Vector2(cos(rotation),sin(rotation))*spd
	
	if mode == "engage":
		trychill()
		findrotto()
		if $strafetimer.time_left == 0:
			strafe()
		if $shoottimer.time_left == 0:
			shoot()
	
	rotation = lerp_angle(rotation,rotationTo,0.1)
	shiv = 0
	if hp/maxhp < min(1-courage,0.5) && !(vari == 7 || vari == 9 || vari == 10):
		shiv = max(((0.5/(hp/maxhp))-(3*courage))/100,0)
	for cir in insight:
		if is_instance_valid(cir)&&cir.vari == 9&&vari!=5:
			shiv += 0.05-(courage/100)
	rotation += randf_range(-shiv,shiv)
	
	if hp>maxhp:
		hp = maxhp
	
	move_and_slide()


func findrotto():
	if insight.size()==0:
		return
	if !is_instance_valid(insight[0]):
		insight.remove_at(0)
		findrotto()
	if insight.size()==0:
		return
	rotationTo = (insight[0].position - position).angle()

func checkforjointeam(cir):#only cast by teamlead
	var diff = abs(cir.ori-ori)
	if vari == 8 && teamlead == null:
		diff /= randf_range(2,4)
	if diff <= 0.1 && cir.power<power:#if compat
		addmember(cir)#im in
	else:
		fight(cir)

func checkforcreateteam(cir):
	var diff = abs(cir.ori - ori)
	if vari == 8 && teamlead == null:
		diff /= randf_range(2,4)
	if diff <= 0.1:#yall compat
		if power > cir.power||vari==6:#if you stronger
			teamlead = self
			addmember(cir)
			addmember(self)
		else:
			cir.teamlead = cir
			cir.addmember(self)
			cir.addmember(cir)
	else:#yall uncompat
		fight(cir)

func fight(cir):
	if !(cir in insight):
		insight.append(cir)#FIGHT
	mode = "engage"
	walking = false

func addmember(cir):#only run by teamlead
	team.append(cir)
	cir.teamlead = self
	for teammate in team:
		if teammate in cir.insight:
			cir.insight.erase(teammate)
		if cir in teammate.insight:
			teammate.insight.erase(cir)
		if teammate.insight.size()==0:
			teammate.trychill()
	if cir.insight.size() == 0:
		cir.trychill()

func shoot():#when shooting
	if teamlead != null:#in a team
		for teammate in teamlead.team:#every teammate
			if teammate.mode == "chill"&&teammate != self&&insight.size()>0:#whos chilling and not myself
				teammate.rotationTo = (insight[0].position - teammate.position).angle()#look at my insight0
	var bul = Bullet.instantiate()
	bul.dmg = 10*randf_range(0.9,1.1)*str
	bul.ownr = self
	var bulrot = rotation + randf_range(-acc,acc)
	bul.velocity = Vector2(cos(bulrot),sin(bulrot))*30*size*bulspd
	bul.position = $bulspawn.global_position
	bul.scale = scale
	bul.colorvar = colorvar
	get_parent().get_parent().get_node("bullets").add_child(bul)
	$shoottimer.wait_time = randf_range(0.9,1.1)*shootspd
	$shoottimer.start()
	$animation.play("shoot")

func strafe():
	if randf()<0.5+(level/20):
		if randf()<0.5:
			var rot = rotation + PI/2
			strafevel = Vector2(cos(rot),sin(rot))*spd
		else:
			var rot = rotation - PI/2
			strafevel = Vector2(cos(rot),sin(rot))*spd
	else:
		strafevel = Vector2.ZERO
	$strafetimer.wait_time = randf_range(0.25,1.5)
	$strafetimer.start()

func takedmg(dmg,source):
	hp -= dmg
	if source.vari == 7:
		get_parent().get_parent().spawnlifeline(self,source,dmg*0.3)
	if is_instance_valid(source):
		if !(source in insight):
			rotationTo = (source.position - position).angle()
		if hp<=0:#giving xp
			if vari == 7:
				source.gainxp((ttlxp*randf_range(0.3,0.4)))
			var gainedxp = randf_range(4,6)+(ttlxp*randf_range(0.3,0.45))
			if source.teamlead == null:
				source.gainxp(gainedxp)
			else:
				source.gainxp(gainedxp*0.5)
				for teammate in source.teamlead.team:
					if teammate.teamlead == teammate:
						teammate.gainxp(gainedxp*0.25)
					else:
						teammate.gainxp(gainedxp*(0.25/(source.teamlead.team.size()-1)))
	if hp<=0:
		if teamlead != null:#if there is a team
			if teamlead != self:#im not team lead
				teamlead.team.erase(self)
				if teamlead.team.size()==1:
					teamlead.teamlead = null
			else:#i am team lead
				if team.size() <= 2:
					for tm in team:
						tm.teamlead = null
				else:
					findnewlead()
		
		if source.vari == 9:
			zombie = true
			hp = maxhp
			ori = 5
			source.addmember(self)
			return
		
		get_parent().remove_child(self)
		queue_free()

func findnewlead():#finds the second most powerful guy in my team to be the new leader, I get erased
	var maxpower = 0
	var second
	if self in team:
		team.erase(self)
	for teammate in team:#calc next team lead
		if teammate.power>maxpower:
			maxpower = teammate.power
			second = teammate
	second.team = team
	second.teamlead = second
	for teammate in team:
		teammate.teamlead = second
	if team.size() == 1:
		second.team = []
		second.teamlead = null

func gainxp(amt):
	xp += amt
	ttlxp += amt
	if xp>=xpcap:
		levelup()
	if teamlead != null && power > teamlead.power*1.02 && teamlead.courage*randf_range(0.9,1.1) < courage:
		rebel()

func rebel():
	teamlead.team.erase(self)
	for teammate in teamlead.team:
		if abs(teammate.ori-ori) <= 0.1 && randf()<0.5:
			teammate.teamlead.team.erase(teammate)
			teammate.teamlead = null
			addmember(teammate)
			if teammate == teamlead && teamlead.team.size()>0:
				teammate.findnewlead()
	if team.size() == 0:
		teamlead = null
	else:
		team.append(self)
		teamlead = self

func levelup():
	xp -= xpcap
	level += 1
	xpcap = pow(1.5,level)+ 3 + pow(level,2)
	if xp >= xpcap:
		levelup()
	maxhp = (maxhp*randf_range(1.04,1.09))+randf_range(1,5)
	hp += maxhp*randf_range(0.1,0.3)
	var multi = randf_range(1.0,1.03)
	size *= multi
	scale *= multi
	str *= randf_range(1.04,1.09)

func _on_walktimer_timeout():
	if mode!="chill":
		return
	walking = true if randf()<0.66 else false
	rotationTo += randf_range(-PI/3,PI/3)
	$walktimer.wait_time = randf_range(1,4)
	$walktimer.start()

func _on_sight_body_entered(body):
	if body == self:
		return
	if body.is_in_group("circle"):
		hid.append(body)

func _on_sight_body_exited(body):
	if hp<=0:
		return
	if body in insight:
		insight.erase(body)
		trychill()
	if body in hid:
		hid.erase(body)

func trychill():
	if insight.size() == 0:
		mode = "chill"
		$walktimer.wait_time = randf_range(1,4)
		$walktimer.start()
		walking = true

func _on_mouse_entered():
	mouseon = true

func _on_mouse_exited():
	mouseon = false
