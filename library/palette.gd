class_name Palette


const BACKGROUND_BLACK: String = "#09090B"
const LIGHT_GREY: String = "#D1D1D1"
const GREY: String = "#685F64"
const DARK_GREY: String = "#202637"
const BLUE: String = "#3E7CB1"
const DARK_BLUE: String = "#152451"
const INDIGO: String = "#540D6E"
const YELLOW: String = "#EAD94C"
const DARK_YELLOW: String = "#99581E"
const CORAL: String = "#ED6A5A"
const DARK_CORAL: String = "#6E180C"
const DEBUG: String = "#AA7DCE"


const DEFAULT_PALETTE: Dictionary = {
	MainTag.BACKGROUND: [BACKGROUND_BLACK, BACKGROUND_BLACK],
	MainTag.GUI_TEXT: [LIGHT_GREY, GREY],
	MainTag.GROUND: [GREY, DARK_GREY],
	MainTag.TRAP: [CORAL, DARK_CORAL],
	MainTag.BUILDING: [BLUE, DARK_BLUE],
	MainTag.ACTOR: [YELLOW, DARK_YELLOW],
	MainTag.INDICATOR: [INDIGO, GREY]
}

const HTML_COLOR_REGEX: String = "^#{0,1}([0-9A-Fa-f]{3}){1,2}$"

static var _color_regex: RegEx = RegEx.new()
static var _color_regex_compiled: bool = false


static func get_color(palette: Dictionary, main_tag: StringName,
		is_light_color: bool) -> String:
	var colors: Array = palette.get(main_tag, DEFAULT_PALETTE[main_tag])
	if is_light_color:
		return colors[0]
	return colors[1]


static func get_verified_palette(palette: Dictionary) -> Dictionary:
	var colors: Array
	var verified_palette: Dictionary = {}
	
	_compile_color_regex()
	for i: StringName in palette.keys():
		if not palette[i] is Array:
			continue
		colors = palette[i]
		if not _is_valid_color_array(colors):
			continue
		verified_palette[i] = colors.duplicate()
	
	return verified_palette


static func _is_valid_color_array(colors: Array) -> bool:
	if colors.size() != 2:
		return false
	for i: Variant in colors:
		if not i is String:
			return false
		if _color_regex.search(i as String) == null:
			return false
	return true


static func _compile_color_regex() -> void:
	if _color_regex_compiled:
		return
	if _color_regex.compile(HTML_COLOR_REGEX) == OK:
		_color_regex_compiled = true
