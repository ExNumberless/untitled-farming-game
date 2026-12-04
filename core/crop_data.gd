class_name CropData
extends RefCounted
## One kind of crop, loaded from a JSON file in content/crops.

var id: StringName
var name: String
var color: Color

## How many nights it takes to go from planted to ripe.
var growth_days: int
