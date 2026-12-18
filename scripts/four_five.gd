extends Node2D

@export var diagram_res : Texture2D
@onready var label = $hud/ColorRect/Label
@onready var player = $player


var hud
var diagram

func _ready():
	hud = self.find_child("hud")
	if hud:
		diagram = hud.find_child("diagram_texture")
		diagram.texture = diagram_res

func _process(delta):
	label.text = "State = " + str(player.current_state)
