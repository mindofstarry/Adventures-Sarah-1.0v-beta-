extends CharacterBody2D


var target_speed : float = 100.0
var max_stamina : float = 100.0
var current_stamina : float = 100.0
var stamina_drain : float = 30.0
var stamina_regen : float = 15.0
var is_sprinting : bool = false
var is_exhausted : bool = false 

func _physics_process(delta: float) -> void:
	
	var current_speed = target_speed


	if current_stamina <= 0:
		is_exhausted = true 

	if is_exhausted and current_stamina >= max_stamina:
		is_exhausted = false 


	if Input.is_action_pressed("shift") and velocity != Vector2.ZERO and not is_exhausted:
		current_speed = target_speed * 1.5
		is_sprinting = true
		current_stamina -= stamina_drain * delta
		$SprintIndicator.show()
	else:
		is_sprinting = false
		current_stamina = min(max_stamina, current_stamina + stamina_regen * delta)
		
		if current_stamina >= max_stamina:
			$SprintIndicator.hide()
		else:
			$SprintIndicator.show()

	current_stamina = clamp(current_stamina, 0.0, max_stamina)

	$SprintIndicator.stop()
	$SprintIndicator.animation = "sprint"
	var frame_index = int((current_stamina / max_stamina) * 8)
	$SprintIndicator.frame = frame_index
	



   
