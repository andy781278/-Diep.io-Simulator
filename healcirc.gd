extends Area2D

var ownr

func _physics_process(delta):
	modulate = Color(1,1,1,$Timer.time_left)

func _on_body_entered(body):
	if body.is_in_group("circle") && is_instance_valid(body)\
	&& is_instance_valid(ownr) && \
	(ownr.teamlead == null || body in ownr.teamlead.team):
		body.hp += ownr.str*2


func _on_timer_timeout():
	queue_free()
