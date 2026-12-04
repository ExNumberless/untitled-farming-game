extends Node3D
## Marks the tile under the mouse, and uses the selected item on it when clicked.

@export var reach := 3.5
@export var can_use_color := Color(1, 1, 1, 0.4)
@export var blocked_color := Color(1, 0.2, 0.2, 0.4)
@export var material: StandardMaterial3D

var _grid: FarmGrid
var _inventory: Inventory
var _player: Node3D
var _mouse_position: Vector2
var _cell: Vector2i


func setup(grid: FarmGrid, inventory: Inventory, player: Node3D) -> void:
	_grid = grid
	_inventory = inventory
	_player = player


func _process(_delta: float) -> void:
	_update_target()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouse:
		_mouse_position = event.position
	if event.is_action_pressed("use_item"):
		_update_target()
		if visible:
			_use_item()


func _update_target() -> void:
	# Find where a line from the camera through the mouse meets the ground.
	var camera := get_viewport().get_camera_3d()
	var hit: Variant = Plane.PLANE_XZ.intersects_ray(
			camera.project_ray_origin(_mouse_position),
			camera.project_ray_normal(_mouse_position))
	if hit == null:
		visible = false
		return

	_cell = FarmView.world_to_cell(hit)
	position = FarmView.cell_to_world(_cell)
	visible = _grid.bounds.has_point(_cell) and position.distance_to(_player.position) <= reach
	material.albedo_color = can_use_color if _can_use_item() else blocked_color


func _can_use_item() -> bool:
	if _inventory.selected_item() == Inventory.HOE:
		return _grid.can_till(_cell)
	return _grid.can_plant(_cell)


func _use_item() -> void:
	var item := _inventory.selected_item()
	if item == Inventory.HOE:
		_grid.till(_cell)
	else:
		_grid.plant(_cell, item)
