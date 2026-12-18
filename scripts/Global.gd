extends Node

signal item_picked(item_name)
signal item_lost(item_name)
signal refresh_inventory

var held_item : String = ""
var previous_slot : int = -1
var all_held_items = []

func _ready():
	item_picked.connect(picked_debug)
	item_lost.connect(lost_debug)

func picked_debug(item : String):
	print("ON GLOBAL item picked ", item)

func lost_debug(item : String):
	print("ON GLOBAL item lost ", item)

var items_preloads : Dictionary = {
	"a leaf": load("res://img/leaf_texture.png"),
	"a berry": load("res://img/berry_texture.png"),
	"a stick": load("res://img/stick_texture.png"),
	"an acorn": load("res://img/acorn_texture.png"),
	"a flower": load("res://img/flower_texture.png"),
	"some raf": load("res://img/raf_texture.png"),
}
