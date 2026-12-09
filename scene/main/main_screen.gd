extends Node2D


const PALETTE: Dictionary = {
	&"BACKGROUND": "#09090B",
	&"LIGHT_GREY": "#D1D1D1",
	&"BLUE": "#3E7CB1",
	&"DARK_BLUE": "#152451",
	&"GREY": "#AA9DA4",
	&"DARK_GREY": "#202637",
	&"YELLOW": "#EAD94C",
	&"CORAL": "#ED6A5A",
	&"DEBUG": "#AA7DCE"
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	RenderingServer.set_default_clear_color(PALETTE["BACKGROUND"])
	_create_pc()

func _create_pc() -> void:
	var pc: Sprite2D = preload("res://sprite/pc.tscn").instantiate()
	pc.modulate = PALETTE["YELLOW"]
	var new_position: Vector2i = Vector2i(0, 0)
	pc.position = _get_position_from_coord(new_position)
	pc.add_to_group(PC_TAG)
	add_child(pc)


# Grid movement setup
const START_X: int = 50
const START_Y: int = 54
const X_STEP: int = 26
const Y_STEP: int = 34

const PC_TAG: StringName = &"pc"

const MOVE_LEFT: StringName = &"move_left"
const MOVE_RIGHT: StringName = &"move_right"
const MOVE_UP: StringName = &"move_up"
const MOVE_DOWN: StringName = &"move_down"

const MOVE_INPUTS: Array[StringName] = [
	MOVE_LEFT,
	MOVE_RIGHT,
	MOVE_UP,
	MOVE_DOWN
]

# function to process moving pc on the grid
func _move_pc(direction: StringName) -> void:
	var pc: Sprite2D = get_tree().get_first_node_in_group(PC_TAG)
	var coord: Vector2i = _get_coord_from_sprite(pc)
	
	match direction:
		MOVE_LEFT:
			coord += Vector2i.LEFT
		MOVE_RIGHT:
			coord += Vector2i.RIGHT
		MOVE_UP:
			coord += Vector2i.UP
		MOVE_DOWN:
			coord += Vector2i.DOWN
	pc.position = _get_position_from_coord(coord)

# process input events
func _unhandled_input(event: InputEvent) -> void:
	for i: StringName in MOVE_INPUTS:
		if event.is_action_pressed(i):
			_move_pc(i)


func _get_position_from_coord(coord: Vector2i,
		offset: Vector2i = Vector2i(0, 0)) -> Vector2i:
	var new_x: int = START_X + X_STEP * coord.x + offset.x
	var new_y: int = START_Y + Y_STEP * coord.y + offset.y
	return Vector2i(new_x, new_y)

func _get_coord_from_sprite(sprite: Sprite2D) -> Vector2i:
	var new_x: int = floor((sprite.position.x - START_X) / X_STEP)
	var new_y: int = floor((sprite.position.y - START_Y) / Y_STEP)
	return Vector2i(new_x, new_y)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
