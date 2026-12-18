extends CanvasLayer

@onready var diagram = $diagram
@onready var diagram_texture = $diagram/MarginContainer/diagram_texture

var parent
var tree
var diagram_res

func _ready():
	diagram.visible = false

func _on_exit_pressed():
	get_tree().change_scene_to_file("res://scenes/start.tscn")

func _on_reset_pressed():
	get_tree().reload_current_scene()

func _on_show_diagram_pressed():
	diagram.visible = !diagram.visible
