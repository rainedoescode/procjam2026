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
	# var pc: Sprite2D = preload("res://sprite/pc.tscn").instantiate()
	var pc: PackedScene = preload("res://sprite/pc.tscn")
	var new_pc: Sprite2D
	var new_position: Vector2i = Vector2i(0, 0)
	
	for i: StringName in PALETTE.keys():
		new_pc = pc.instantiate()
		new_pc.position = _get_position_from_coord(new_position)
		new_pc.modulate = PALETTE[i]
		add_child(new_pc)
		# print(_get_coord_from_sprite(new_pc))
		new_position.x += 1


# Grid movement setup
const START_X: int = 50
const START_Y: int = 54
const X_STEP: int = 26
const Y_STEP: int = 34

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
