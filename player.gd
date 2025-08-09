extends CharacterBody2D

@onready var cam = $camera

const MAXSPD = 3000
const ACCEL = 800

func _physics_process(delta):
	
	if Input.is_action_pressed("+"):
		cam.zoom*=Vector2(1.01,1.01)
	if Input.is_action_pressed("-"):
		cam.zoom*=Vector2(0.99,0.99)
	
	if Input.is_action_just_pressed("zoomin"):
		cam.zoom*=Vector2(1.05,1.05)
	if Input.is_action_just_pressed("zoomout"):
		cam.zoom*=Vector2(0.95,0.95)
	
	if Input.is_action_just_pressed("space"):
		if !get_tree().paused:
			get_tree().paused = true
		else:
			get_tree().paused = false
	
	if Input.is_action_just_pressed("1"):
		Engine.time_scale = 0.25
	if Input.is_action_just_pressed("2"):
		Engine.time_scale = 1
	if Input.is_action_just_pressed("3"):
		Engine.time_scale = 3
	
	var dir = getInput()
	if dir.length() == 0:
		velocity *= 0.9
	else:
		get_parent().mouseon = null
		velocity = getInput() * ACCEL
		velocity = Vector2(clamp(velocity.x,-MAXSPD,MAXSPD),clamp(velocity.y,-MAXSPD,MAXSPD))
	
	move_and_slide()

func getInput():
	var dir = Vector2.ZERO
	dir = Vector2(int(Input.is_action_pressed("d"))-int(Input.is_action_pressed("a")),\
	int(Input.is_action_pressed("s"))-int(Input.is_action_pressed("w")))
	return dir.normalized()
