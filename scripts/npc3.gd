extends Node2D

@onready var button = $Button
@onready var sprite = $sprite
@onready var dialogue = $dialogue
@onready var dialogue_label = $dialogue/Label

var lines : Array[String] = [
	"Hi!",
	"Hello!",
	"Howdy!",
	"G'day, mate!",
	"Добрый вечер."
]

signal moving(value : bool)

func _ready():
	sprite.play("idle")
	sprite.speed_scale = 1.0
	button.visible = false
	dialogue_label.text = lines.pick_random()

func _on_area_2d_body_entered(body):
	if body.name == "player":
		button.visible = true

func _on_area_2d_body_exited(body):
	if body.name == "player":
		button.visible = false
		dialogue.visible = false
		moving.emit(true)

func _input(event):
	if event.is_action_pressed("ui_select"):
		if button.visible == false:
			return
		else:
			button.visible = false
			dialogue_label.text = lines.pick_random()
			dialogue.visible = true
			moving.emit(false)
