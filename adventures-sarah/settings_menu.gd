extends CanvasLayer 

@onready var texture_rect: TextureRect = $TextureRect
@onready var texture_button: TextureButton = $TextureButton


func _ready() -> void:
	visible = false
	process_mode = Node.PROCESS_MODE_ALWAYS

func _unhandled_input(event: InputEvent) -> void:
	if GlobalData.is_new_game:
		return

	if Input.is_action_just_pressed("pause_menu"):
		if visible:
			close_menu()
		else:
			open_menu()

func open_menu() -> void:
	visible = true
	get_tree().paused = true 
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE) 

func close_menu() -> void:
	visible = false
	get_tree().paused = false 
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED) 

func _on_continue_pressed() -> void:
	close_menu()


func _on_reload_pressed() -> void:
	if get_tree() != null:
		TransitionOverlayManager.start_transition()
		GlobalData.current_health = 100.0
		GlobalData.current_time_passed = 360.0
		GlobalData.is_past_midnight = false
		GlobalData.is_sleeping = false
		GlobalData.is_burning = false
		GlobalData.is_daddy_attacking = false
		GlobalData.is_enemy_alive = true
		GlobalData.is_new_game = true
		GlobalData.saved_logs_in_pile = 0
		GlobalData.has_log = false
		GlobalData.saved_inventory_items = []
		
		visible = false
		get_tree().paused = false
		await get_tree().create_timer(1.0).timeout
		

func _on_exit_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file("res://MainMenu.tscn") 
