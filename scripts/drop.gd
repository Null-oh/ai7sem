extends Node2D

#@export_enum("big", "small", "tiny") var size : String
@export_enum(
	"an acorn",
	"a berry",
	"some raf",
	"a leaf",
	"a flower",
	"a stick"
	) var my_name : String

@onready var acorn = $sprites/acorn
@onready var stick = $sprites/stick
@onready var flower = $sprites/flower
@onready var leaf = $sprites/leaf
@onready var berry = $sprites/berry
@onready var raf = $sprites/raf

var sprites = []


func _ready():
	sprites.append(acorn)
	sprites.append(stick)
	sprites.append(flower)
	sprites.append(leaf)
	sprites.append(berry)
	sprites.append(raf)
	
	for i in sprites:
		i.visible = false
	
	match my_name:
		"an acorn": acorn.visible = true
		"a berry": berry.visible = true
		"some raf": raf.visible = true
		"a leaf": leaf.visible = true
		"a flower": flower.visible = true
		"a stick": stick.visible = true

func _on_area_2d_body_entered(body):
	if body.name == "player":
		body.item = my_name
		
		Global.item_picked.emit(my_name)
		if Global.all_held_items.size() < 3:
			Global.all_held_items.append(my_name)
			print("ON DROP added: ", my_name)
		else:
			print("ON DROP no space")
		print("ON DROP global.all_held = ", Global.all_held_items)
		print("=======================")
		
		self.visible = false
		await get_tree().create_timer(5.0).timeout
		self.visible = true
