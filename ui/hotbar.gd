extends HBoxContainer
## Shows what the player carries. Click an item or press its number to select it.

var _inventory: Inventory


func setup(inventory: Inventory, crops: Dictionary[StringName, CropData]) -> void:
	_inventory = inventory
	for i in inventory.slots.size():
		var item := inventory.slots[i]
		var label := "Hoe"
		if item != Inventory.HOE:
			label = "%s seeds (%d days)" % [crops[item].name, crops[item].growth_days]
		var button := Button.new()
		button.text = "%d  %s" % [i + 1, label]
		button.toggle_mode = true
		button.focus_mode = Control.FOCUS_NONE
		button.custom_minimum_size = Vector2(120, 48)
		button.pressed.connect(inventory.select.bind(i))
		add_child(button)
	inventory.selection_changed.connect(_show_selection)
	_show_selection()


func _unhandled_key_input(event: InputEvent) -> void:
	if event.is_pressed():
		_inventory.select(event.physical_keycode - KEY_1)


func _show_selection() -> void:
	for i in get_child_count():
		(get_child(i) as Button).set_pressed_no_signal(i == _inventory.selected)
