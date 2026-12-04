class_name Calendar
extends RefCounted
## Keeps track of the day. Time only passes when the player sleeps.

signal day_started

var day := 1


func sleep() -> void:
	day += 1
	day_started.emit()
