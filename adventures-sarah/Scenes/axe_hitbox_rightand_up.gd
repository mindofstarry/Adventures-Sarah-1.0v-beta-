extends Area2D

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Daddy":

		if $CollisionShape2D.disabled and $CollisionShape2D2.disabled:
			return
			

		var player = get_parent() 
		var direction_to_daddy = (body.global_position - player.global_position).normalized()
		
		if direction_to_daddy.x > 0.5 and not $CollisionShape2D.disabled:
			if body.has_method("apply_stun"):
				body.apply_stun(2.0)
				
		elif direction_to_daddy.y < -0.5 and not $CollisionShape2D2.disabled:
			if body.has_method("apply_stun"):
				body.apply_stun(2.0)
