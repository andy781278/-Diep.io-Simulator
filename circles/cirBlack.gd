extends circle

func _ready():
	super()
	vari = 9
	ori = 5
	maxhp *= randf_range(1.1,1.2)
	hp = maxhp
	spd *= randf_range(1.1,1.2)
	str *= randf_range(1.1,1.2)
	teamlead = self
	team.append(self)

func _on_walktimer_timeout():
	super()
func _on_sight_body_entered(body):
	super(body)
func _on_sight_body_exited(body):
	super(body)
func _on_mouse_entered():
	super()
func _on_mouse_exited():
	super()
