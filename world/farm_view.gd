class_name FarmView
extends Node3D
## Draws the farm grid. It only displays the data and never changes it.

const PLOT_SCENE := preload("res://world/plot.tscn")
const GROWING_COLOR := Color(0.3, 0.6, 0.2)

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
	if crop_id != FarmGrid.NO_CROP:
		_show_crop(_plot_nodes[cell], _crops[crop_id], _grid.get_age(cell))


## Shows a seed on the first day, then green stalks that get taller, then the ripe crop.
func _show_crop(plot: Node3D, crop: CropData, age: int) -> void:
	var is_ripe := age >= crop.growth_days
	var material := StandardMaterial3D.new()
	material.albedo_color = crop.color if age == 0 or is_ripe else GROWING_COLOR

	var seed_marker: MeshInstance3D = plot.get_node("Seed")
	seed_marker.visible = age == 0
	seed_marker.material_override = material

	var stalks: Node3D = plot.get_node("Stalks")
	stalks.visible = age > 0
	stalks.scale.y = clampf(float(age) / crop.growth_days, 0.01, 1.0)
	for stalk: MeshInstance3D in stalks.get_children():
		stalk.material_override = material
