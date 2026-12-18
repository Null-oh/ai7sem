extends Node2D

var drops = []
var goal
@onready var nav_agent = $player/NavigationAgent2D

func _ready():
	drops = $drops.get_children()


func _on_acorn_button_pressed():
	for i in drops:
		if i.my_name == "an acorn":
			nav_agent.target_position = i.global_position
			goal = i
			break

func _on_berry_button_pressed():
	for i in drops:
		if i.my_name == "a berry":
			nav_agent.target_position = i.global_position
			goal = i
			break

func _on_raf_button_pressed():
	for i in drops:
		if i.my_name == "some raf":
			nav_agent.target_position = i.global_position
			goal = i
			break

func _on_leaf_button_pressed():
	for i in drops:
		if i.my_name == "a leaf":
			nav_agent.target_position = i.global_position
			goal = i
			break

func _on_flower_button_pressed():
	for i in drops:
		if i.my_name == "a flower":
			nav_agent.target_position = i.global_position
			goal = i
			break

func _on_stick_button_pressed():
	for i in drops:
		if i.my_name == "a stick":
			nav_agent.target_position = i.global_position
			goal = i
			break


func _on_timer_timeout():
	if nav_agent.target_position != goal.global_position:
		nav_agent.target_position = goal.global_position
	$Timer.start()
