class_name ContentLoader
extends RefCounted
## Turns the JSON files in content/ into typed objects.
## Only this script knows that content is stored as JSON.

const CROPS_DIR := "res://content/crops"


## Returns every valid crop, keyed by ID. Invalid files are reported and skipped.
static func load_crops() -> Dictionary[StringName, CropData]:
	var crops: Dictionary[StringName, CropData] = {}
	for file_name in ResourceLoader.list_directory(CROPS_DIR):
		if file_name.get_extension() != "json":
			continue
		var path := CROPS_DIR.path_join(file_name)
		var crop := parse_crop(FileAccess.get_file_as_string(path), path)
		if crop == null:
			continue
		if crops.has(crop.id):
			push_error("%s: another crop already uses the id \"%s\"" % [path, crop.id])
			continue
		crops[crop.id] = crop
	return crops


## Returns null if the text isn't a valid crop. `path` is only used in error messages.
static func parse_crop(text: String, path: String) -> CropData:
	var json := JSON.new()
	if json.parse(text) != OK:
		push_error("%s, line %d: %s" % [path, json.get_error_line() + 1, json.get_error_message()])
		return null
	if not json.data is Dictionary:
		push_error("%s: expected an object in { }" % path)
		return null

	var data: Dictionary = json.data
	for field: String in ["id", "name", "color"]:
		if not data.get(field) is String or data[field] == "":
			push_error("%s: \"%s\" must be text" % [path, field])
			return null
	if not Color.html_is_valid(data["color"]):
		push_error("%s: \"color\" must look like \"#e8c15a\"" % path)
		return null
	var growth_days: Variant = data.get("growth_days")
	# JSON has only one number type, so even whole numbers load as floats.
	if not growth_days is float or growth_days < 1 or growth_days != floorf(growth_days):
		push_error("%s: \"growth_days\" must be a whole number, 1 or more" % path)
		return null

	var crop := CropData.new()
	crop.id = data["id"]
	crop.name = data["name"]
	crop.color = Color.html(data["color"])
	crop.growth_days = int(growth_days)
	return crop
