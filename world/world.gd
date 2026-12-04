extends Node3D
## Creates the game's data and gives it to the nodes that need it.

## The farm's tiles. This matches the size of the Ground node.
const BOUNDS := Rect2i(-20, -20, 40, 40)


func _ready() -> void:
	var crops := ContentLoader.load_crops()
	var grid := FarmGrid.new(BOUNDS)
	var calendar := Calendar.new()
	var inventory := Inventory.new(crops.keys())

	calendar.day_started.connect(grid.grow)

	$Player.limits = Rect2(BOUNDS)
	$FarmView.setup(grid, crops)
	$Crosshair.setup(grid, inventory, $Player)
	$HUD/Hotbar.setup(inventory, crops)
	$HUD/DayPanel.setup(calendar)
