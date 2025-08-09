extends circle

func _ready():
	super()
	vari = 1
	var multi = randf_range(1.2,1.6)
	size *= multi
	maxhp *= multi
	hp = maxhp
	spd /= multi
	courage += 0.1
	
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
