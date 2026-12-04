class_name FarmGrid
extends RefCounted
## The farm as plain 2D data. It knows nothing about the 3D scene.

signal cell_changed(cell: Vector2i)

const NO_CROP := &""

var bounds: Rect2i

## Every plot, keyed by grid coordinate. The value is the planted crop's ID, or NO_CROP.
var _plots: Dictionary[Vector2i, StringName] = {}

## How many days each planted crop has grown, keyed by grid coordinate.
var _ages: Dictionary[Vector2i, int] = {}


func _init(grid_bounds: Rect2i) -> void:
	bounds = grid_bounds


func has_plot(cell: Vector2i) -> bool:
	return _plots.has(cell)


func get_crop(cell: Vector2i) -> StringName:
	return _plots.get(cell, NO_CROP)


func get_age(cell: Vector2i) -> int:
	return _ages.get(cell, 0)


func can_till(cell: Vector2i) -> bool:
	return bounds.has_point(cell) and not has_plot(cell)


func till(cell: Vector2i) -> void:
	if can_till(cell):
		_plots[cell] = NO_CROP
		cell_changed.emit(cell)


func can_plant(cell: Vector2i) -> bool:
	return has_plot(cell) and get_crop(cell) == NO_CROP


func plant(cell: Vector2i, crop_id: StringName) -> void:
	if can_plant(cell):
		_plots[cell] = crop_id
		_ages[cell] = 0
		cell_changed.emit(cell)


## Grows every planted crop by one day.
func grow() -> void:
	for cell in _ages:
		_ages[cell] += 1
		cell_changed.emit(cell)
