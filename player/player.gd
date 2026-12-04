extends CharacterBody3D
## Moves the character. The camera is a child of this node, so it follows along.

@export var speed := 5.0

## The area the player can walk in, set by the world.
var limits: Rect2


func _physics_process(_delta: float) -> void:
	var input := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = Vector3(input.x, 0, input.y) * speed
	move_and_slide()
	position.x = clampf(position.x, limits.position.x, limits.end.x)
	position.z = clampf(position.z, limits.position.y, limits.end.y)
	if input != Vector2.ZERO:
		$Body.rotation.y = atan2(-input.x, -input.y)
