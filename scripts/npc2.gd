extends Node2D

@export var player : CharacterBody2D

@onready var button = $Button
@onready var sprite = $sprite
@onready var dialogue = $dialogue
@onready var dialogue_label = $dialogue/Label


var drops = [
	"an acorn",
	"a berry",
	"some raf",
	"a leaf",
	"a flower",
	"a stick"
	]

signal i_got
var i_want : String :
	set(value):
		if i_want != value:
			i_want = value
			i_got.emit()

signal leaving

func _ready():
	sprite.play("idle")
	sprite.speed_scale = 1.0
	button.visible = false
	i_want = drops.pick_random()
	dialogue_label.text = "I want " + i_want + "!"

func _process(_delta):
	if !player:
		print("no player")
		return

func _on_area_2d_body_entered(body):
	if body.name == "player":
		button.visible = true

func _on_area_2d_body_exited(body):
	if body.name == "player":
		button.visible = false
		dialogue.visible = false

func _input(event):
	if event.is_action_pressed("ui_select"):
		if button.visible == false:
			return
		else:
			button.visible = false
			dialogue.visible = true
			
			if player.item == i_want:
				player.item = "none"
				
				drops.erase(i_want)
				
				if drops.size() > 0:
					i_want = drops.pick_random()
					dialogue_label.text = "Now I want " + i_want + "!"
				else:
					dialogue_label.text = "Thanks! Bye-bye!"
					fly_away()
				
			elif player.item == "none":
				dialogue_label.text = "I want " + i_want + "!"
			else:
				dialogue_label.text = "No, I want " + i_want + "!"

func fly_away():
	sprite.speed_scale = 2.0
	leaving.emit()
