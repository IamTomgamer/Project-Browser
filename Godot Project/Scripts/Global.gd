extends Node

var current_project = ""
var categories = []
var tags = []
var people = []
var apps = []

func _ready():
	var options_path = get_options_path()
	categories = load_json(options_path.path_join("Categories.json"))
	apps = load_json(options_path.path_join("Apps.json"))
	tags = load_json(options_path.path_join("Tags.json"))
	people = load_json(options_path.path_join("People.json"))

func get_options_path() -> String:
	# Use res:// during development, external folder after export
	if OS.has_feature("editor"):
		print("Editor Mode Activated")
		return "res://All Options"
	else:
		print("Exported App Mode Activated")
		return OS.get_executable_path().get_base_dir().path_join("All Options")

func load_json(path: String) -> Variant:
	if FileAccess.file_exists(path):
		var file = FileAccess.open(path, FileAccess.READ)
		var content = file.get_as_text()
		var result = JSON.parse_string(content)
		if typeof(result) == TYPE_DICTIONARY and result.has("error"):
			if result.error == OK:
				return result.result
		elif typeof(result) == TYPE_ARRAY or typeof(result) == TYPE_DICTIONARY:
			return result
		else:
			push_error("Unexpected JSON structure in: %s" % path)
	else:
		push_error("File not found: %s" % path)
	return []
