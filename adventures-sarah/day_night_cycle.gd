extends CanvasModulate

@export var day_color: Color = Color(1.0, 1.0, 1.0, 1.0)
@export var night_color: Color = Color(0.109, 0.12, 0.193, 1.0)

@export var cycle_duration: float = 1440.0

@onready var clock_label: Label = $"../clock_ui/ClockContainer"

func _ready() -> void:
	pass

	
func _process(delta: float) -> void:
	var total_minutes: int = int(GlobalData.current_time_passed)
	var hours: int = (total_minutes / 60) % 24
	var minutes: int = total_minutes % 60
	color= Color(1.0, 1.0, 1.0, 1.0)
	var current_time_passed: float = 360.0 
	var raw_wave: float = -cos((float(total_minutes) / cycle_duration) * 2.0 * PI)
	
	var weight: float = (1.0 - raw_wave) / 2.0
	color = day_color.lerp(night_color, weight)
	


	var am_pm: String = "a.m."
	if hours >= 12:
		am_pm = "p.m."
		
	var display_hours: int = hours
	if hours > 12:
		display_hours = hours - 12
	if hours == 0:
		display_hours = 12
		am_pm = "a.m."
		
	var time_string: String = "%02d:%02d %s" % [display_hours, minutes, am_pm]
	
	if clock_label:
		clock_label.text = time_string
