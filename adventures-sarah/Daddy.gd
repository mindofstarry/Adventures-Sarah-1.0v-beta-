extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D

const CHASE_SPEED = 140.0
var attack_cooldown: float = 0.0
var successful_attacks_landed: int = 0
var last_facing_direction: String = "down"
var is_stunned: bool = false
var stun_timer: float = 0.0

func _ready() -> void:
	GlobalData.is_past_midnight = false
	GlobalData.is_daddy_attacking = false
	attack_cooldown = 0.0
	is_stunned = false
	
	await get_tree().process_frame
	var player_node = GlobalData.current_player
	
	if player_node:
		var current_scene_name = get_tree().current_scene.name
		var spawn_offset: Vector2 = Vector2.ZERO
		
		if current_scene_name == "homeinside":
			var random_x: float = randf_range(-250.0, 250.0)
			var random_y: float = randf_range(-200.0, 0.0) 
			spawn_offset = Vector2(random_x, random_y)
		else:

			var random_x: float = randf_range(-1000.0, 1000.0)
			var random_y: float = randf_range(-500.0, 0.0)
			spawn_offset = Vector2(random_x, random_y)
			
		global_position = player_node.global_position + spawn_offset




func _physics_process(delta: float) -> void:
	if is_stunned:
		stun_timer -= delta
		velocity = Vector2.ZERO
		move_and_slide()
		if $AnimatedSprite2D.sprite_frames.has_animation("StunDaddy"):
			$AnimatedSprite2D.play("StunDaddy") 
		if stun_timer <= 0.0:
			is_stunned = false
			print("[DEBUG] Daddy broke out of the stun loop!")
		return 
	var current_scene_name = get_tree().current_scene.name
	if current_scene_name == "homeinside" and GlobalData.is_fireplace_permanently_lit == true:
		visible = false 
		velocity = Vector2.ZERO
		move_and_slide()
		return
		
	if attack_cooldown > 0:
		attack_cooldown -= delta
		
	if GlobalData.current_time_passed >= 0.0 and GlobalData.current_time_passed < 360.0:
		visible = true
		process_mode = PROCESS_MODE_INHERIT
		
		var player_node = get_node_or_null("/root/TheImagineWorld/CharacterBody2D")
		if player_node:
			var distance_to_player = global_position.distance_to(player_node.global_position)
			var direction_vector = (player_node.global_position - global_position).normalized()

			determine_facing_direction(direction_vector)
		
			if distance_to_player <= 10.0:
				if attack_cooldown <= 0:
					execute_attack_sequence()
			else:
				var CHASE_SPEED: float = 140.0
				global_position += direction_vector * CHASE_SPEED * delta
			
				var walk_anim_name = "walk_" + last_facing_direction
				if $AnimatedSprite2D.sprite_frames.has_animation(walk_anim_name):
					$AnimatedSprite2D.play(walk_anim_name)
	else:
		visible = false
		process_mode = PROCESS_MODE_DISABLED
		velocity = Vector2.ZERO
		move_and_slide()

func determine_facing_direction(dir: Vector2) -> void:
	if abs(dir.x) > abs(dir.y):
		if dir.x > 0:
			last_facing_direction = "right"
		else:

			last_facing_direction = "left"
	else:
		if dir.y > 0:
			last_facing_direction = "down"
		else:
			last_facing_direction = "up"

func execute_attack_sequence() -> void:
	if is_stunned or GlobalData.current_health <= 0.0:
		return

	var target_attack_anim = "attack_" + last_facing_direction
	
	if $AnimatedSprite2D.sprite_frames.has_animation(target_attack_anim):
		$AnimatedSprite2D.play(target_attack_anim)
		GlobalData.is_daddy_attacking = true
		attack_cooldown = 1.0


func _on_animated_sprite_2d_frame_changed() -> void:
	var sprite_node = $AnimatedSprite2D
	if sprite_node.animation.begins_with("attack_"):
		if sprite_node.frame == 3: 
			deal_damage_to_sarah()

func deal_damage_to_sarah() -> void:
	var player = GlobalData.current_player
	if player:
		var distance_to_player = global_position.distance_to(player.global_position)
		if distance_to_player <= 10.0:
			GlobalData.current_health = clamp(GlobalData.current_health - 20.0, 0.0, 100.0)
			GlobalData.health_changed.emit()



func apply_stun(duration: float) -> void:
	if is_stunned:
		return
		
	is_stunned = true
	stun_timer = duration 
	
	var sprite_node = $AnimatedSprite2D

	if sprite_node.sprite_frames.has_animation("StunDaddy"):
		sprite_node.play("StunDaddy")
	else:
		sprite_node.stop()
		
	print("[DEBUG] Stun applied to Daddy for ", duration, " seconds!")



	stun_timer = duration


		


func _on_shape_left_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" or body.is_in_group("player") or "Sarah" in body.name:
		print("[COMBAT] Daddy hit Sarah from the right!")
		GlobalData.current_health = clamp(GlobalData.current_health - 20.0, 0.0, 100.0)
		GlobalData.health_changed.emit()

func _on_shape_down_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" or body.is_in_group("player") or "Sarah" in body.name:
		print("[COMBAT] Daddy hit Sarah from the right!")
		GlobalData.current_health = clamp(GlobalData.current_health - 20.0, 0.0, 100.0)
		GlobalData.health_changed.emit()


func _on_shape_right_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" or body.is_in_group("player") or "Sarah" in body.name:
		print("[COMBAT] Daddy hit Sarah from the right!")
		GlobalData.current_health = clamp(GlobalData.current_health - 20.0, 0.0, 100.0)
		GlobalData.health_changed.emit()
	


func _on_shape_up_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" or body.is_in_group("player") or "Sarah" in body.name:
		print("[COMBAT] Daddy hit Sarah from the right!")
		GlobalData.current_health = clamp(GlobalData.current_health - 20.0, 0.0, 100.0)
		GlobalData.health_changed.emit()
