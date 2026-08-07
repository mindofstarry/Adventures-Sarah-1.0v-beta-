extends Node

const LIGHT_DEACTIVATION_RADIUS: float = 30.0

func _process(_delta: float) -> void:
	var hour: int = int(GlobalData.current_time_passed / 60.0) % 24
	var is_valid_time: bool = (hour >= 0 and hour < 6)
	
	var sarah = get_tree().root.find_child("CharacterBody2D", true, false) as Node2D
	var daddy = get_tree().root.find_child("Daddy", true, false) as Node2D 
	
	for flower in get_tree().get_nodes_in_group("frost_flowers"):
		if flower is Node2D:
			var anyone_close: bool = false
			
			if sarah:
				var dist_to_sarah = flower.global_position.distance_to(sarah.global_position)
				if dist_to_sarah <= LIGHT_DEACTIVATION_RADIUS:
					anyone_close = true
					
			if daddy:
				var dist_to_daddy = flower.global_position.distance_to(daddy.global_position)
				if dist_to_daddy <= LIGHT_DEACTIVATION_RADIUS:
					anyone_close = true
			
			var flower_light = flower.get_node_or_null("PointLight2D") as PointLight2D
			if flower_light:
				if is_valid_time and not anyone_close:
					flower_light.enabled = true
					
					var pulse = abs(sin(Time.get_ticks_msec() / 400.0)) * 0.4 + 0.6
					flower_light.energy = pulse
				else:
					flower_light.enabled = false
