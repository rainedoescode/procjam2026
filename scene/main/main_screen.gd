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
	var x: int = 0
	
	for i: StringName in PALETTE.keys():
		new_pc = pc.instantiate()
		new_pc.position = Vector2i(50 + x, 50)
		new_pc.modulate = PALETTE[i]
		add_child(new_pc)
		x += 30


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
