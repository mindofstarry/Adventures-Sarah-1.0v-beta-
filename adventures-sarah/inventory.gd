extends TextureRect

const LOG_IMAGE = preload("res://log.png")

var item_displayed = false

func _process(_delta: float):
	if name == "Frame3":   
		if GlobalData.has_log and not item_displayed:
			create_log_icon()
			item_displayed = true
		elif not GlobalData.has_log and item_displayed:
			for child in get_children():
				if child is TextureRect:
					child.queue_free() 
			item_displayed = false


func create_log_icon() -> void:
	var new_icon = TextureRect.new()
	new_icon.texture = LOG_IMAGE
	
	new_icon.expand_mode = TextureRect.EXPAND_KEEP_SIZE
	new_icon.stretch_mode = TextureRect.STRETCH_KEEP_CENTERED
	
	new_icon.scale = Vector2(5.0, 5.0) 
	
	new_icon.pivot_offset = size / 10
	
	new_icon.set_anchors_and_offsets_preset(Control.PRESET_CENTER, Control.PRESET_MODE_MINSIZE)
	
	new_icon.position.x -= 6
	
	add_child(new_icon)
	
