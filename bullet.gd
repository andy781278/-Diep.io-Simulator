extends Area2D

var ownr
var dmg
var velocity
var life = 60*1.5
var colorvar = Color(0,0,0)

func _physics_process(delta):
	translate(velocity)
	life -= 1
	if life<=0:
		die()

func die():
	#position = Vector2(9999999,9999999)
	#get_parent().remove_child(self)
	queue_free()

func _on_body_entered(body):
	if body.is_in_group("wall"):
		die()
	if body.is_in_group("circle") && is_instance_valid(body) && is_instance_valid(ownr):
		if ownr.teamlead != null && body in ownr.teamlead.team:
			return
		body.takedmg(dmg,ownr)
		die()
