extends TextureRect

@onready var dark_overlay: TextureRect = self
@onready var text_label: RichTextLabel = $RichTextLabel

var is_monologue_playing: bool = false
var original_text_pos: Vector2
var shake_intensity: float = 2.0

func _ready() -> void:
	dark_overlay.visible = false
	text_label.visible = false
	original_text_pos = text_label.position

func _process(_delta: float) -> void:

	if is_monologue_playing and text_label and text_label.visible:
		var offset_x = randf_range(-shake_intensity, shake_intensity)
		var offset_y = randf_range(-shake_intensity, shake_intensity)
		text_label.position = original_text_pos + Vector2(offset_x, offset_y)

func trigger_wobble_cinematic() -> void:
	if is_monologue_playing:
		return
		
	is_monologue_playing = true
	
	if text_label:
		text_label.rotation = 0.0
		text_label.scale = Vector2(1.0, 1.0)
		text_label.text = "[center]I can't sleep right now![/center]"

	dark_overlay.modulate.a = 1.0
	dark_overlay.visible = true
	text_label.visible = true

	await get_tree().create_timer(3.0).timeout

	var fade_out = create_tween()
	fade_out.tween_property(dark_overlay, "modulate:a", 0.0, 0.8)
	await fade_out.finished

	is_monologue_playing = false
	dark_overlay.visible = false
	text_label.visible = false
	text_label.position = original_text_pos
