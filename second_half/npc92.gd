extends Node2D

@export var player : CharacterBody2D

@onready var button = $Button
@onready var sprite = $sprite
@onready var dialogue = $dialogue
@onready var dialogue_label = $dialogue/Label
var dialogue_resource = load("res://second_half/nine-two.dialogue")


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
			GlobalNineTwo.want = i_want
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
			#dialogue.visible = true
			
			if GlobalNineTwo.is_start:
				DialogueManager.show_dialogue_balloon(dialogue_resource, "offer")
				GlobalNineTwo.is_start = false
			
			else:
				if player.item == i_want:
					player.item = "none"
					
					drops.erase(i_want)
					
					if drops.size() > 0:
						i_want = drops.pick_random()
						#dialogue_label.text = "Now I want " + i_want + "!"
						DialogueManager.show_dialogue_balloon(dialogue_resource, "correct")
					else:
						DialogueManager.show_dialogue_balloon(dialogue_resource, "finish")
						fly_away()
					
				elif player.item == "none":
					DialogueManager.show_dialogue_balloon(dialogue_resource, "empty")
				
				else:
					DialogueManager.show_dialogue_balloon(dialogue_resource, "wrong")

func fly_away():
	sprite.speed_scale = 2.0
	leaving.emit()
