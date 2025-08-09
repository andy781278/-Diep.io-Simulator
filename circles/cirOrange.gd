extends circle

func _ready():
	super()
	vari = 6
	courage = randf_range(0.95,1.15)
	var multi = randf_range(1.0,1.15)
	size *= multi
	maxhp *= multi
	hp = maxhp
	spd /= multi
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
