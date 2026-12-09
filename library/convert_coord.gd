class_name ConvertCoord


# Grid movement setup
const START_X: int = 50
const START_Y: int = 54
const X_STEP: int = 26
const Y_STEP: int = 34

static func get_position_from_coord(coord: Vector2i,
		offset: Vector2i = Vector2i(0, 0)) -> Vector2i:
	var new_x: int = START_X + X_STEP * coord.x + offset.x
	var new_y: int = START_Y + Y_STEP * coord.y + offset.y
	return Vector2i(new_x, new_y)


static func get_coord_from_sprite(sprite: Sprite2D) -> Vector2i:
	var new_x: int = floor((sprite.position.x - START_X) / X_STEP)
	var new_y: int = floor((sprite.position.y - START_Y) / Y_STEP)
	return Vector2i(new_x, new_y)
