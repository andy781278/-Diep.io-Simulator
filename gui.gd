extends CanvasLayer

var theme = preload("res://theme.tres")
@onready var rankbtn = $leaderboards/rank/rankbtn
@onready var statopt= $leaderboards/stat/statopt
@onready var names = $leaderboards/names
@onready var stats = $leaderboards/stat
@onready var Circles = get_parent().get_node("circles")

var emptystyle = preload("res://empty_style.tres")
var inmouse
var circles
var reversed = false

func _ready():
	var label
	for i in 10:
		label = getlabel()
		label.text = str(i+1)+"."
		label.theme = theme
		$leaderboards/rank.add_child(label)
	label = getlabel()
	label.text = "Names"
	label.theme = theme
	label.custom_minimum_size.x = 200
	$leaderboards/names.add_child(label)
	for i in 10:
		label = getbtn()
		label.text = "Joe"
		label.theme = theme
		names.add_child(label)
	for i in 10:
		label = getlabel()
		label.text = "100"
		label.theme = theme
		stats.add_child(label)

func getlabel():
	var label = Label.new()
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_constant_override("outline_size",10)
	label.add_theme_color_override("font_outline_color",Color.BLACK)
	return label

func getbtn():
	var btn = Button.new()
	btn.add_theme_constant_override("outline_size",10)
	btn.add_theme_color_override("font_outline_color",Color.BLACK)
	btn.add_theme_stylebox_override("normal",emptystyle)
	btn.add_theme_stylebox_override("pressed",emptystyle)
	btn.pressed.connect(btnpressed.bind(btn))
	return btn

func updateleaderboard():
	circles = partition(Circles.get_children())#sorted
	if !reversed:
		circles.reverse()
	for rank in 10:
		var namepos = names.get_child(rank+1)
		namepos.text = circles[rank].dname
		namepos.self_modulate = Color.BISQUE+circles[rank].colorvar
		var statpos = stats.get_child(rank+1)
		statpos.text = str(snapped(getstat(circles[rank]),0.01))
		statpos.self_modulate = Color.BISQUE+circles[rank].colorvar
		var rankpos = $leaderboards/rank.get_child(rank+1)
		rankpos.self_modulate = Global.colors[circles[rank].vari]

func partition(circles):
	var sorted = []
	if circles.size()<=1:
		return circles
	var lastcir = circles[circles.size()-1]#3
	var smallercir = []
	var biggercir = []
	for cir in circles:
		if cir == lastcir:
			continue
		if getstat(cir)<getstat(lastcir):
			smallercir.append(cir)
		else:
			biggercir.append(cir)
	sorted.append_array(partition(smallercir))
	sorted.append(lastcir)
	sorted.append_array(partition(biggercir))
	return sorted

func getstat(cir):
	match statopt.selected:
		0:
			return cir.power
		1:
			return cir.level
		2:
			return cir.size
		3:
			return cir.maxhp
		4:
			return cir.spd
		5:
			return 1/cir.shootspd
		6:
			return 1/cir.acc
		7:
			return cir.str
		8:
			return cir.courage
		9:
			return cir.ori

func btnpressed(btn):
	var cir = circles[btn.get_index()-1]
	if is_instance_valid(cir):
		get_parent().mouseon = cir
		get_parent().get_node("gui/items").show()
	
func _on_rankbtn_pressed():
	reversed = true if reversed == false else false
