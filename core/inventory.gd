class_name Inventory
extends RefCounted
## What the player carries. Seeds are unlimited for now, so nothing is counted.

signal selection_changed

const HOE := &"hoe"

## The hoe, followed by the ID of each crop the player has seeds for.
var slots: Array[StringName] = [HOE]
var selected := 0


func _init(crop_ids: Array) -> void:
	for crop_id: StringName in crop_ids:
		slots.append(crop_id)


func select(index: int) -> void:
	if index >= 0 and index < slots.size():
		selected = index
		selection_changed.emit()


func selected_item() -> StringName:
	return slots[selected]
