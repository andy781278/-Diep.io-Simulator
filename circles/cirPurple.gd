extends circle

func _ready():
	super()
	vari = 7
	ori = (randf()*2)+1.05
	maxhp *= randf_range(1.1,1.3)
	hp = maxhp
	spd *= randf_range(1.1,1.4)
	str *= randf_range(1.1,1.25)
	bulspd = 2
func _physics_process(delta):
	super(delta)
	accboost = 0.6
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
