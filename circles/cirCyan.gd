extends circle
var healcirc = preload("res://healcirc.tscn")

func _ready():
	super()
	vari = 8 # change orientation randomly, then have a bigger range
	$barrel.hide()
	var multi = randf_range(1.5,1.8)
	spd *= multi
	shootspd *= multi

func shoot():
	if teamlead != null:#in a team
		for teammate in teamlead.team:#every teammate
			if teammate.mode == "chill"&&teammate != self&&insight.size()>0:#whos chilling and not myself
				teammate.rotationTo = (insight[0].position - teammate.position).angle()#look at my insight0
	spawnhealcircle()
	$shoottimer.wait_time = randf_range(0.9,1.1)*shootspd
	$shoottimer.start()

func spawnhealcircle():
	var healcir = healcirc.instantiate()
	healcir.ownr = self
	healcir.position = position
	get_parent().get_parent().add_child(healcir)

func _on_walktimer_timeout():
	super()
func _on_sight_body_entered(body):
	super(body)
func _on_sight_body_exited(body):
	super(body)
func trychill():
	super()
func _on_mouse_entered():
	super()
func _on_mouse_exited():
	super()
