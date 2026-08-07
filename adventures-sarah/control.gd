extends Control

const LOADING_SCREEN_PATH = "res://transition_overlay.tscn"
const SAVE_FILE_PATH = "user://savegame.data" # I deleted it func.

@onready var button_container: VBoxContainer = $VBoxContainer

func _ready() -> void:
	pass

	for button in button_container.get_children():
		if button is Button:
			button.custom_minimum_size = Vector2(240, 50)
			button.alignment = HORIZONTAL_ALIGNMENT_CENTER
			button.modulate.a = 0.6
			button.mouse_filter = Control.MOUSE_FILTER_PASS
			button.mouse_entered.connect(func(): button.modulate.a = 1.0)
			button.mouse_exited.connect(func(): button.modulate.a = 0.6)


func _on_new_game_button_pressed() -> void:
	
	print("Stats of Global Data")
	get_tree().paused = false
	GlobalData.current_health = 100.0
	GlobalData.saved_inventory_items.clear()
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

	if is_instance_valid(InventoryManager):
		InventoryManager.items = []
		if InventoryManager.has_signal("inventory_updated"):
			InventoryManager.inventory_updated.emit()
			
	var inv_node = get_tree().current_scene.find_child("InventoryManager", true, false)
	if inv_node:
		inv_node.items = []
		inv_node.inventory_updated.emit()
	GlobalData.is_new_game = true
	GlobalData.intro_dialogue_played = false
	var global_layer = get_node_or_null("/root/GlobalUi")
	if global_layer == null:
		global_layer = get_node_or_null("/root/GlobalUI") 

	if global_layer != null:
		global_layer.visible = true
		

		var label_node = global_layer.get_node_or_null("RichTextLabel")
		if label_node: label_node.visible = true
			
		var button_node = global_layer.get_node_or_null("Button")
		if button_node: button_node.visible = true
	else:
		get_tree().change_scene_to_file("res://Adventures Sarah.tscn")

	GlobalData.intro_dialogue_played = false
	
	GlobalData.target_scene_to_load = "res://Adventures Sarah.tscn"
	get_tree().change_scene_to_file(GlobalData.target_scene_to_load)
	TransitionOverlayManager.start_transition()
	

func _on_settings_button_pressed() -> void:
	print("The button setting doesn't work now")

func _on_exit_button_pressed() -> void:

	get_tree().quit()
