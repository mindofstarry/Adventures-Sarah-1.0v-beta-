extends TextureRect
var story_lines: Array[String] = [
	"Hi! I'm Sarah.",
	"...",
	"...",
	"Sarah: Oh, yes, I'll tell you about that cabin...",
	"Sarah: My dad and I've been moved in here recently.",
	"Sarah: After 5 a.m., he left and didn't return to the cabin.",
	"Sarah: I'm worried about him",
	"[???] Are you hoping? Huh.",
	"Sarah: What? What do you mean?",
	"[???] Never mind...",
]
var current_line: int = 0
var is_skipping_intro: bool = false
var evening_triggered: bool = false



@onready var text_label: RichTextLabel = $RichTextLabel
@onready var skip_button: Button = $Button

func _ready() -> void:
	if get_tree() != null and get_tree().current_scene.name == "MainMenu":
		self.visible = false
		return

	if GlobalData.skip_button_was_pressed:
		text_label.text = ""
		visible = false
		skip_button.visible = false
		return 
	if get_tree() != null and "homeinside" in get_tree().current_scene.name.to_lower() and not GlobalData.has_played_intro_whisper:
		GlobalData.has_played_intro_whisper = true
		visible = true
		skip_button.visible = false
		text_label.text = "Hey, Do u hear me?"
		await get_tree().create_timer(3.0).timeout
		text_label.text = ""
	current_line = GlobalData.current_story_line
	if current_line < story_lines.size():
		visible = true
		skip_button.visible = true
		text_label.text = story_lines[current_line]
		run_auto_story_loop()
	else:
		visible = false
		skip_button.visible = false
	if get_tree().current_scene.name == "MainMenu":
		self.visible = false
		text_label.visible = false
		skip_button.visible = false
		return

func _process(delta: float) -> void:
	var total_minutes: int = int(GlobalData.current_time_passed / 60) % 24 * 60
	if total_minutes >= 1080 and total_minutes < 1140:
		if not evening_triggered:
			evening_triggered = true
			show_evening_overlay_message()


func run_auto_story_loop() -> void:
	while current_line < story_lines.size():
		if is_skipping_intro:
			break
			
		text_label.text = story_lines[current_line]
		await get_tree().create_timer(3.0).timeout
		if is_skipping_intro:
			break
			
		current_line += 1
	text_label.text = ""
	GlobalData.is_new_game = false
	visible = false
	skip_button.visible = false

func start_global_conversation(dialogue_key: String) -> void:
	if GlobalData.dialogues.has(dialogue_key):
		GlobalData.active_dialogue_list = GlobalData.dialogues[dialogue_key]
		GlobalData.active_dialogue_index = 0
		GlobalData.is_dialogue_playing = true
		visible = true
		display_current_line()

func display_current_line() -> void:
	var index = GlobalData.active_dialogue_index
	var current_list = GlobalData.active_dialogue_list
	if index < current_list.size():
		text_label.text = current_list[index]
	else:
		visible = false
		text_label.text = current_list[index]
		GlobalData.is_dialogue_playing = false

func _input(event: InputEvent) -> void:
	if is_skipping_intro:
		return
	if GlobalData.is_dialogue_playing and event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		if GlobalData.active_dialogue_index + 1 < GlobalData.active_dialogue_list.size():
			GlobalData.active_dialogue_index += 1
			display_current_line()
		else:
			visible = false
			skip_button.visible = false

			
func _on_button_pressed() -> void:
	GlobalData.skip_button_was_pressed = true
	is_skipping_intro = true
	current_line = 999
	
	text_label.text = ""
	visible = false
	skip_button.visible = false
	
	if has_node("/root/TransitionOverlayManager"):
		for child in TransitionOverlayManager.get_children():
			if child is CanvasLayer or child is Control:
				child.visible = false
	if get_tree() != null:
		get_tree().paused = false




func show_evening_overlay_message() -> void:

	var label = $"../DarkOverlay/RichTextLabel"
	if label:
		var overlay = label.get_parent()
		if overlay:
			overlay.visible = true

		label.text = "[color=white][font_size=28][b]I'm tired... Hurry home... I want to sleep...[/b][/font_size][/color]"
		label.visible = true
		
		var current_scene_name = get_tree().current_scene.scene_file_path
		
		if "homeinside" in current_scene_name.to_lower():
			label.text = "[color=white][font_size=28][b]I'm tired... I want to sleep...[/b][/font_size][/color]"
		else:
			label.text = "[color=white][font_size=28][b]I'm tired... Hurry home... I want to sleep...[/b][/font_size][/color]"

		
		if get_tree() != null:
			await get_tree().create_timer(4.0).timeout

		if get_tree() != null and get_tree().current_scene.name != "MainMenu":
			if is_instance_valid(label):
				label.visible = false
			var overlay_node = label.get_parent() if is_instance_valid(label) else null
			if is_instance_valid(overlay_node):
				overlay_node.visible = false
		await get_tree().create_timer(4.0).timeout
		label.visible = false
