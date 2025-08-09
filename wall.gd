extends StaticBody2D

var mode = 0

func _ready():
	if mode == 0:
		$collider.shape.size.x = randf_range(70,700)
		$collider.shape.size.y = randf_range(70,700)
	else:
		$collider.shape.size.x = randf_range(30,200)
		$collider.shape.size.y = randf_range(30,200)
	$color.size = $collider.shape.size
	$color.position -= $color.size/2
	rotation = randf_range(0,2*PI)
