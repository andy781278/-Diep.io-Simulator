extends circle

func _ready():
	super()
	vari = 2
	var multi = randf_range(0.5,0.7)
	size *= multi
	maxhp *= multi
	hp = maxhp
	spd /= multi
	courage -= 0.1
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
