extends Control

@onready var grid = $VBoxContainer/ScrollContainer/GridContainer
var project_card_scene = preload("res://Scenes/ProjectCard.tscn")

func _ready():
	var base_path = get_projects_path()
	var dir = DirAccess.open(base_path)
	if dir:
		var folders = dir.get_directories()
		for folder in folders:
			if folder != "All Options":
				spawn_project_card(folder)
	else:
		push_error("Could not open projects directory: %s" % base_path)

func get_projects_path() -> String:
	if OS.has_feature("editor"):
		return "res://testprojects"
	else:
		return OS.get_executable_path().get_base_dir()

func spawn_project_card(folder_name: String):
	var card = project_card_scene.instantiate()
	var base_path = get_projects_path()
	var folder_path = base_path.path_join(folder_name)

	card.set_project(folder_name, folder_path)
	grid.add_child(card)

	# Connect the button's pressed signal here
	var button = card.get_node("OpenButton")  # Adjust path if nested
	if button:
		button.pressed.connect(func():
			Global.current_project = folder_name
			var result = get_tree().change_scene_to_file("res://Scenes/Project.tscn")
			if result != OK:
				push_error("Failed to load Project.tscn")
			else:
				print(Global.current_project)
		)
	else:
		push_error("OpenButton not found in spawned card")
