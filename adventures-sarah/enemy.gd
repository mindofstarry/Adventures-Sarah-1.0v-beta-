extends CharacterBody2D

@onready var animated_sprite = $AnimatedSprite2D
@onready var collision_shape = $CollisionShape2D

func _ready():
	visible = false

func _process(delta: float) -> void:
	var total_minutes : int = int(GlobalData.current_time_passed)
	var hour : int = total_minutes / 60

	if GlobalData.is_past_midnight:
		appear_at_midnight()

	if hour >= 6 and hour < 24:
		visible = false


func appear_at_midnight():
	visible = true
	GlobalData.is_past_midnight = false
	
	play_directional_animation("down")

func play_directional_animation(direction: String):
	if direction == "down":
		animated_sprite.play("down_animation")
		collision_shape.position = Vector2(0, 15) 
	elif direction == "up":
		animated_sprite.play("up_animation")
		collision_shape.position = Vector2(0, -15)
	elif direction == "left":
		animated_sprite.play("left_animation")
		collision_shape.position = Vector2(-15, 0)
	elif direction == "right":
		animated_sprite.play("right_animation")
		collision_shape.position = Vector2(15, 0) 
func _on_collision_shape_2d_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		GlobalData.current_health -= 35.0
		GlobalData.current_health = clamp(GlobalData.current_health, 0.0, 100.0)
