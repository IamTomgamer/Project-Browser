extends VBoxContainer

@onready var button = $OpenButton  # No type hint
func _ready():
	print("OpenButton node:", button)
	print("Type:", typeof(button))
	if project_name != "":
		set_project_name(project_name)
		

var project_name: String
var project_path: String

func get_projects_path() -> String:
	if OS.has_feature("editor"):
		return "res://testprojects"
	else:
		return OS.get_executable_path().get_base_dir()

func set_project(nameprj: String, path: String) -> void:
	project_name = nameprj
	project_path = path



func set_project_name(folder_name: String) -> void:
	if button == null:
		push_error("OpenButton node not found or not a Button type")
		return

	# Set button text
	button.text = folder_name
	button.disabled = false

	# Build folder path
	var base_path = get_projects_path()
	var folder_path = base_path.path_join(folder_name)

	# Try to load PNG thumbnail
	var thumb_path = folder_path.path_join("thumb.png")
	if FileAccess.file_exists(thumb_path):
		var image := Image.new()
		var err := image.load(thumb_path)
		if err == OK:
			var texture := ImageTexture.create_from_image(image)
			button.icon = texture
			return
		else:
			push_error("Failed to load thumb.png for %s" % folder_name)

	# Fallback: Try to load SVG icon
	var svg_path := "res://icon.svg"
	if FileAccess.file_exists(svg_path):
		var texture := load(svg_path) as Texture2D
		if texture:
			button.icon = texture
		else:
			push_error("SVG file exists but failed to load: %s" % svg_path)
	else:
		push_warning("No thumbnail or SVG found for %s" % folder_name)
