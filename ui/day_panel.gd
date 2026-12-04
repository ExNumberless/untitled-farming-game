extends VBoxContainer
## Shows the day, and lets the player sleep until the next one.

var _calendar: Calendar


func setup(calendar: Calendar) -> void:
	_calendar = calendar
	$SleepButton.pressed.connect(calendar.sleep)
	calendar.day_started.connect(_show_day)
	_show_day()


func _unhandled_key_input(event: InputEvent) -> void:
	# Holding a key down repeats it. Ignoring the repeats means one press is one night.
	if event.is_pressed() and not event.is_echo() and event.physical_keycode == KEY_Z:
		_calendar.sleep()


func _show_day() -> void:
	$DayLabel.text = "Day %d" % _calendar.day
