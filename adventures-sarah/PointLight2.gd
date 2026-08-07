extends PointLight2D

var time = 0.0

func _process(delta):
	time += delta * 5.0 
	energy = 2.0 + sin(time) * 0.2 
