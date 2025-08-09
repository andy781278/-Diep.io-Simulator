extends Area2D

var ownr
var healamt

func _physics_process(delta):
	if !is_instance_valid(ownr):
		queue_free()
	else:
		var posdif = ownr.position-position
		position += (posdif/100)+(posdif.normalized()*10)
	
func _on_body_entered(body):
	if body==ownr:
		queue_free()
		body.hp += healamt*randf_range(0.9,1.1)
