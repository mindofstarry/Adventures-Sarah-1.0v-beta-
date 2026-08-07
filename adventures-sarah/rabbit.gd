extends CharacterBody2D


enum State { WANDER, FLEE }
var current_state: State = State.WANDER

const WANDER_SPEED = 40.0
const FLEE_SPEED = 100.0
const DETECTION_RADIUS = 120.0
const ESCAPE_RADIUS = 200.0


var wander_direction: Vector2 = Vector2.ZERO
var wander_timer: float = 0.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D
var player_target: CharacterBody2D = null

func _ready() -> void:
	var parent_node = get_parent()
	if parent_node and parent_node.has_node("CharacterBody2D"):
		player_target = parent_node.get_node("CharacterBody2D")
	_pick_random_wander()

func _physics_process(delta: float) -> void:
	if player_target == null:
		return

	var vector_to_player = player_target.global_position - global_position
	var distance_to_player = vector_to_player.length()


	match current_state:
		State.WANDER:
			if distance_to_player < DETECTION_RADIUS:
				current_state = State.FLEE
			else:
				_process_wander(delta)

		State.FLEE:
			if distance_to_player > ESCAPE_RADIUS:
				current_state = State.WANDER
				_pick_random_wander() 
			else:
				_process_flee(vector_to_player)

	move_and_slide()

func _process_wander(delta: float) -> void:
	wander_timer -= delta
	if wander_timer <= 0:
		_pick_random_wander()

	if wander_direction == Vector2.ZERO:
		velocity = Vector2.ZERO
		animated_sprite.stop()
	else:
		velocity = wander_direction * WANDER_SPEED
		update_walk_animation(wander_direction)

func _process_flee(vector_to_player: Vector2) -> void:
	var flee_direction = -vector_to_player.normalized()
	velocity = flee_direction * FLEE_SPEED
	update_walk_animation(flee_direction)

func _pick_random_wander() -> void:
	wander_timer = randf_range(1.5, 3.5) 
	if randf() < 0.4:
		wander_direction = Vector2.ZERO 
	else:
		var angle = randf() * TAU 
		wander_direction = Vector2(cos(angle), sin(angle))

func update_walk_animation(direction: Vector2) -> void:
	if abs(direction.x) > abs(direction.y):
		if direction.x > 0:
			animated_sprite.play("move_right")
		else:
			animated_sprite.play("move_left")
	else:
		if direction.y > 0:
			animated_sprite.play("move_down")
		else:
			animated_sprite.play("move_up")
