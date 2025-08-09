extends circle

func _ready():
	super()
	vari = 3
	var multi = randf_range(1.2,1.6)
	str *= multi
	shootspd *= multi
	$animation.speed_scale = 1/shootspd
	courage += 0.15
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
