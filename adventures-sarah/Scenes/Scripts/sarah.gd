extends CharacterBody2D


@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var sprint_bar: ColorRect = $sprint_bar
@onready var hitbox_right_up: CollisionShape2D = $AxeHitboxRightandUp/CollisionShape2D
@onready var hitbox_left: CollisionShape2D = $AxeHitboxLeft/CollisionShape2D
@onready var hitbox_down: CollisionShape2D = $AxeHitboxDown/CollisionShape2D


@onready var black_indicators = [
	$Black, $Black2, $Black3, $Black4, $Black5, $Black6
]


const WALK_SPEED = 100.0
const SPRINT_SPEED = 250.0
var current_speed = WALK_SPEED
var last_attack_time: int = 0



const MAX_STAMINA = 100.0
var current_stamina = MAX_STAMINA
var stamina_drain_rate = 30.0
var stamina_regen_rate = 10.0


const MAX_BAR_WIDTH = 16.0 


var is_exhausted = false
var is_sprinting = false
var is_attacking = false
var can_attack: bool = true
var is_dead: bool = false
var is_shielded: bool = false
var shield_duration: float = 1.5 
var is_collapsing: bool = false
var is_showing_notification: bool = false
var last_direction: Vector2 = Vector2.DOWN

func _ready() -> void:

	$AxeHitboxLeft.body_entered.connect(_on_axe_hitbox_left_body_entered)
	$AxeHitboxDown.body_entered.connect(_on_axe_hitbox_down_body_entered)
	$AxeHitboxRightandUp.body_entered.connect(_on_axe_hitbox_right_and_up_body_entered)
	$AxeHitboxRightandUp/CollisionShape2D.disabled = true
	$AxeHitboxRightandUp/CollisionShape2D.disabled = true
	$AxeHitboxLeft/CollisionShape2D.disabled = true
	$AxeHitboxDown/CollisionShape2D.disabled = true

	
	add_to_group("player")
	current_stamina = MAX_STAMINA
	set_indicator_visibility(false)
	GlobalData.signal_died.connect(trigger_death_scene)


	

func _physics_process(delta: float) -> void:
	if is_dead:
		velocity = Vector2.ZERO
		move_and_slide()
		return 
		
	var total_minutes: int = int(GlobalData.current_time_passed / 60) % 24 * 60
	if total_minutes >= 1080 and total_minutes < 1140:
		var warning_shown: bool = false
		var is_showing_notification: bool = false
		show_game_notification("Im' tired! Get to bed before 7:00 PM!")

	if total_minutes >= 1140:
		trigger_exhaustion_death()
	if GlobalData.current_health <= 0.0:
		trigger_death_scene()

		
	var input_direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	var is_moving = input_direction != Vector2.ZERO
	

	if is_moving:
		last_direction = input_direction
	var wants_to_sprint = Input.is_action_pressed("sprint")
	
	if wants_to_sprint and is_moving and not is_exhausted:
		is_sprinting = true
		current_speed = SPRINT_SPEED
	else:
		is_sprinting = false
		current_speed = WALK_SPEED

	
	if is_sprinting:
		current_stamina -= stamina_drain_rate * delta
		if current_stamina <= 0.0:
			current_stamina = 0.0
			is_exhausted = true
	else:
		current_stamina += stamina_regen_rate * delta
		if current_stamina >= MAX_STAMINA:
			current_stamina = MAX_STAMINA
			is_exhausted = false
		elif not Input.is_action_pressed("sprint"):
			is_exhausted = false

	
	velocity = input_direction * current_speed
	move_and_slide()

	
	update_character_movement_animation(input_direction, is_sprinting)
	update_stamina_bar_ui()
	
func update_character_movement_animation(direction: Vector2, sprinting: bool) -> void:
	var anim_to_play = ""
	if direction == Vector2.ZERO:
		var idle_dir = "down"
		if last_direction.x > 0: idle_dir = "right"
		elif last_direction.x < 0: idle_dir = "left"
		elif last_direction.y > 0: idle_dir = "down"
		elif last_direction.y < 0: idle_dir = "up"
		anim_to_play = "idle_" + idle_dir
	else:
		var move_dir = "down"
		if direction.x > 0: move_dir = "right"
		elif direction.x < 0: move_dir = "left"
		elif direction.y > 0: move_dir = "down"
		elif direction.y < 0: move_dir = "up"
		
		var movement_type = "sprint_" if sprinting else "walk_"
		anim_to_play = movement_type + move_dir
	if not is_attacking:
		animated_sprite.play(anim_to_play)

func update_stamina_bar_ui() -> void:
	if is_sprinting or current_stamina < MAX_STAMINA:
		set_indicator_visibility(true)
		
		
		var stamina_pct = current_stamina / MAX_STAMINA
		sprint_bar.size.x = stamina_pct * MAX_BAR_WIDTH
		
		
		if is_sprinting:
			sprint_bar.color = Color.GREEN
		else:
			sprint_bar.color = Color.RED
	else:
		set_indicator_visibility(false)
		
@warning_ignore("shadowed_variable_base_class")
func set_indicator_visibility(is_visible: bool) -> void:
	sprint_bar.visible = is_visible
	for node in black_indicators:
		if node != null:
			node.visible = is_visible
			












func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("attack") and not GlobalData.is_indoors:
		if not is_attacking and can_attack:
			execute_attack_sequence()

func execute_attack_sequence() -> void:
	can_attack = false
	is_attacking = true
	
	var current_anim = $AnimatedSprite2D.animation
	var facing = "down"
	
	if "right" in current_anim: facing = "right"
	elif "left" in current_anim: facing = "left"
	elif "up" in current_anim: facing = "up"
	elif "down" in current_anim: facing = "down"

	velocity = Vector2.ZERO

	var active_hitbox: CollisionShape2D = null
	if facing == "right":
		active_hitbox = $AxeHitboxRightandUp/CollisionShape2D
	elif facing == "up":
		active_hitbox = $AxeHitboxRightandUp/CollisionShape2D
	elif facing == "left":
		active_hitbox = $AxeHitboxLeft/CollisionShape2D
	elif facing == "down":
		active_hitbox = $AxeHitboxDown/CollisionShape2D

	if active_hitbox:
		active_hitbox.disabled = false
		
	$AnimatedSprite2D.play("attack_" + facing)

	await get_tree().create_timer(0.2).timeout
	
	if active_hitbox:
		active_hitbox.disabled = true
		
	print("[DEBUG] Axe is reloading for 20 seconds...")
	is_attacking = false
	await get_tree().create_timer(20.0).timeout
	
	# 4. Allow her to swing the axe again
	can_attack = true
	print("[DEBUG] Axe fully reloaded! Ready to swing.")


func _on_axe_hitbox_left_body_entered(body: Node2D) -> void:
	handle_axe_collision(body)


func _on_axe_hitbox_down_body_entered(body: Node2D) -> void:
	handle_axe_collision(body)


func _on_axe_hitbox_right_and_up_body_entered(body: Node2D) -> void:
	handle_axe_collision(body)



func handle_axe_collision(body: Node2D) -> void:
	if is_dead or is_shielded:
		return
	if body.name == "Daddy":
		if body.has_method("get_stunned"):
			body.get_stunned()
		elif body.has_method("apply_stun"):
			body.apply_stun(2.0)
		if not is_dead:
			trigger_shield_protection()
			
func trigger_shield_protection() -> void:
	is_shielded = true
	print("Shield is activative...")
	
	modulate.a = 0.5 
	

	await get_tree().create_timer(shield_duration).timeout
	

	is_shielded = false
	modulate.a = 1.0 
	print("Shield expired.")

func trigger_death_scene() -> void:
	if is_dead:
		return
	is_dead = true
	
	velocity = Vector2.ZERO
	
	$AnimatedSprite2D.stop()
	$AnimatedSprite2D.frame = 0
	$AnimatedSprite2D.play("death")
	
	await Engine.get_main_loop().create_timer(2.0).timeout
	TransitionOverlayManager.start_transition()
	await Engine.get_main_loop().create_timer(1.0).timeout
	GlobalData.current_health = GlobalData.max_health
	GlobalData.health_changed.emit()
	is_dead = false
	is_collapsing = false
	Engine.get_main_loop().change_scene_to_file("res://MainMenu.tscn")

	
func show_game_notification(message: String, display_time: float = 3.0, text_color: String = "red") -> void:

	var label = $"../DarkOverlay/RichTextLabel"
	if label and not is_showing_notification:
		is_showing_notification = true
		
		label.text = "[center][color=" + text_color + "][b]" + message + "[/b][/color][/center]"
		label.visible = true
		
		await Engine.get_main_loop().create_timer(display_time).timeout
		
		label.visible = false
		is_showing_notification = false

	
func trigger_exhaustion_death() -> void:
	if is_dead or is_collapsing:
		return
		
	is_collapsing = true
	print("[SYSTEM] 7:00 PM Exceeded! Sarah is fainting from exhaustion.")
	velocity = Vector2.ZERO
	set_process_input(false)
	velocity = Vector2.ZERO
	set_process_input(false)
	is_collapsing = false
	trigger_death_scene()
	
	
