extends circle

func _ready():
	super()
	vari = 4
	var multi = randf_range(0.3,0.6)
	str *= multi
	shootspd *= multi
	$animation.speed_scale = 1/shootspd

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
