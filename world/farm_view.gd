class_name FarmView
extends Node3D
## Draws the farm grid. It only displays the data and never changes it.

const PLOT_SCENE := preload("res://world/plot.tscn")

var _grid: FarmGrid
var _crops: Dictionary[StringName, CropData]
var _plot_nodes: Dictionary[Vector2i, Node3D] = {}


## The middle of a tile in the 3D world. Each tile is 1 meter wide.
static func cell_to_world(cell: Vector2i) -> Vector3:
	return Vector3(cell.x + 0.5, 0, cell.y + 0.5)


static func world_to_cell(point: Vector3) -> Vector2i:
	return Vector2i(floori(point.x), floori(point.z))


func setup(grid: FarmGrid, crops: Dictionary[StringName, CropData]) -> void:
	_grid = grid
	_crops = crops
	_grid.cell_changed.connect(_on_cell_changed)


func _on_cell_changed(cell: Vector2i) -> void:
	if not _plot_nodes.has(cell):
		var new_plot: Node3D = PLOT_SCENE.instantiate()
		new_plot.position = cell_to_world(cell)
		add_child(new_plot)
		_plot_nodes[cell] = new_plot

	var crop_id := _grid.get_crop(cell)
	var seed_marker: MeshInstance3D = _plot_nodes[cell].get_node("Seed")
	seed_marker.visible = crop_id != FarmGrid.NO_CROP
	if seed_marker.visible:
		var seed_material := StandardMaterial3D.new()
		seed_material.albedo_color = _crops[crop_id].color
		seed_marker.material_override = seed_material
