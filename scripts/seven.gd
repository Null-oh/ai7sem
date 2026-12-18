extends Node2D

@onready var npc = $Npc
@onready var spots = $spots
@onready var mark_6 = $mark6

@export var diagram_res : Texture2D
var hud
var diagram

var move_tween : Tween

var dialogue_resource = load("res://second_half/nine-two.dialogue")

func _ready():
	npc.position = spots.get_children().pick_random().global_position
	npc.i_got.connect(fly_somewhere)
	npc.leaving.connect(leave)
	
	hud = self.find_child("hud")
	if hud:
		diagram = hud.find_child("diagram_texture")
		diagram.texture = diagram_res
	
	GlobalNineTwo.is_start = true
	#DialogueManager.show_dialogue_balloon(dialogue_resource, "start")


func fly_somewhere():
	while true:
		var new_spot = spots.get_children().pick_random().global_position
		if new_spot != npc.position:
			if move_tween:
				move_tween.kill()
			
			move_tween = create_tween()
			move_tween.set_ease(Tween.EASE_IN_OUT)
			move_tween.set_trans(Tween.TRANS_CUBIC)
			move_tween.tween_property(npc, "position", new_spot, 3.0)
			break

func leave():
	if move_tween:
			move_tween.kill()
	move_tween = create_tween()
	move_tween.set_ease(Tween.EASE_IN_OUT)
	move_tween.set_trans(Tween.TRANS_CUBIC)
	move_tween.tween_property(npc, "position", mark_6.global_position, 3.0)
