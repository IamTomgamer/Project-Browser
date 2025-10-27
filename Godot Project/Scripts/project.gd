extends Control

@onready var PrjName = $HBoxContainer/VBoxContainer/PrjName
func _ready():
	pass
	PrjName.text = Global.current_project
