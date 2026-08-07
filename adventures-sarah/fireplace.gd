extends Area2D

@onready var fire_sprite = $FireSprite
const BURN_DURATION_MINUTES: float = 30.0 

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	
	if GlobalData.is_fireplace_permanently_lit:
		var time_elapsed = GlobalData.current_time_passed - GlobalData.fire_start_time
		if time_elapsed < 0:
			time_elapsed += 1440.0
			
		if time_elapsed >= BURN_DURATION_MINUTES:
			extinguish_fireplace()
		else:
			fire_sprite.play("burn")
			get_node("../PointLight2D").enabled = true
			
			var minutes_left = BURN_DURATION_MINUTES - time_elapsed
			start_burn_timer(minutes_left)
	else:
		fire_sprite.play("noburn")
		get_node("../PointLight2D").enabled = false

func _on_body_entered(body: Node2D) -> void:
	if body.name == "CharacterBody2D" and not GlobalData.is_fireplace_permanently_lit:
		if GlobalData.has_log:
			GlobalData.has_log = false
			GlobalData.is_fireplace_permanently_lit = true
			GlobalData.fire_start_time = GlobalData.current_time_passed
			
			fire_sprite.play("burn")
			get_node("../PointLight2D").enabled = true
			
			start_burn_timer(BURN_DURATION_MINUTES)

func start_burn_timer(duration_minutes: float) -> void:
	var real_seconds = duration_minutes / 2.0
	
	await get_tree().create_timer(real_seconds).timeout
	
	var current_elapsed = GlobalData.current_time_passed - GlobalData.fire_start_time
	if current_elapsed < 0: current_elapsed += 1440.0
	
	if current_elapsed >= BURN_DURATION_MINUTES and GlobalData.is_fireplace_permanently_lit:
		extinguish_fireplace()

func extinguish_fireplace() -> void:
	GlobalData.is_fireplace_permanently_lit = false
	fire_sprite.play("noburn")
	var light = get_node_or_null("../PointLight2D")
	if light:
		light.enabled = false
