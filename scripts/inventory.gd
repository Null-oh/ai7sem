extends NinePatchRect

@onready var slots = [
	$MarginContainer/HBoxContainer/slot1,
	$MarginContainer/HBoxContainer/slot2,
	$MarginContainer/HBoxContainer/slot3
]

func _ready():
	Global.item_picked.connect(update)
	Global.item_lost.connect(update)
	Global.refresh_inventory.connect(refresh)
	
	var count : int = 0
	for i in slots:
		i.my_index = count
		count += 1
	
	print("ON INV:")
	for i in slots:
		print("Slot: ", i, ", index: ", i.my_index)
	print("=========================================")

func update(drop_name: String):
	print("ON INV:")
	print("Signalled item:", drop_name)
	
	if !Global.items_preloads.has(drop_name):
		print("NO ITEM")
		return
	
	for i in slots:
		print("Slot found: ", i)
		
		var rect = i.find_child("item")
		print("Rect found:", rect)
		
		if rect.texture == null and drop_name != "" and Global.items_preloads.has(drop_name):
			rect.texture = Global.items_preloads[drop_name]
			i.my_item = drop_name
			return
		
		for key in Global.items_preloads:
			if Global.items_preloads[key] == rect.texture:
				i.my_item = key
				print("my_name of the slot: ", i.my_item)
				break
		
		print("Texture from global: ", Global.items_preloads[i.my_item])
		
		print("=========================================")

func refresh():
	for i in slots:
		var rect = i.find_child("item")
		if i.my_item != "" and Global.items_preloads.has(i.my_item):
			rect.texture = Global.items_preloads[i.my_item]
		else:
			rect.texture = null

func _unhandled_input(event):
	if event.is_action_pressed("drop_item"):
		print("drop_item on INV")
		for i in slots:
			if i.button_pressed:
				print("Button pressed")
				Global.all_held_items.erase(i.my_item)
				print("ON INV Global.all_held = ", Global.all_held_items)
				i.my_item = ""
				Global.held_item = ""
				Global.previous_slot = -1
				Global.refresh_inventory.emit()
				print("ON INV Global.all_held after drop = ", Global.all_held_items)
