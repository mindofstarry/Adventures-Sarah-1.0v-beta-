extends Control

@export var minutes_per_real_second: float = 1.0
@export var current_hour: int = 12 
@export var current_minute: int = 0
var time_accumulator: float = 0.0
@onready var hour_texture : TextureRect = $HourTexture
@onready var minute_tens_texture : TextureRect = $MinuteTensTexture
@onready var minute_ones_texture : TextureRect = $MinuteOnesTexture
@onready var am_pm_texture : TextureRect = $AmPmTexture

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	var total_minutes : int = int(GlobalData.current_time_passed) % 1440
	var current_hour : int = total_minutes / 60
	var current_minute : int = total_minutes % 60
	
	var display_hour : int = current_hour
	if current_hour > 12:
		display_hour = current_hour - 12
	elif current_hour == 0:
		display_hour = 12
		
	var tens_digit : int = current_minute / 10
	var ones_digit : int = current_minute % 10
	
	hour_texture.texture = load("res://" + str(display_hour) + ".png")
	minute_tens_texture.texture = load("res://" + str(tens_digit) + ".png")
	minute_ones_texture.texture = load("res://" + str(ones_digit) + ".png")
	
	if current_hour >= 12:
		am_pm_texture.texture = load("res://p.png") # PM
	else:
		am_pm_texture.texture = load("res://a.png") # AM
