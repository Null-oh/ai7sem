extends TextureButton

@onready var item = $item
var my_item : String = ""
var my_index : int = -1

func _ready():
	self.pressed.connect(on_slot_pressed)

func on_slot_pressed():
	print("SLOT PRESSED: ", self.name)
	
	if my_index == -1:
		print("error: no index")
		print("==============================")
		return
	
	print("Global.held_item = ", Global.held_item) #before taking
	
	if Global.held_item == "": #empty hand - take mine
		if my_item != "": #im not empty - set me as previous
			Global.held_item = my_item
			Global.previous_slot = my_index
			print("Item taken: ", my_item)
	else: #have smth: put smth in me, put the held item in previous
		if my_item == "": #im empty, put and thats all
			my_item = Global.held_item
			Global.held_item = ""
			print("Item put down: ", my_item)
		else: #i'm not empty, put mine in previous
			
			for slot in get_parent().get_children():
				if Global.previous_slot == -1:
					print("smth wrong with global prev slot")
					break
				
				if slot.my_index == Global.previous_slot:
					slot.fill(my_item)
					Global.previous_slot = -1
					print("called to fill")
					break
			
			my_item = Global.held_item
			Global.all_held_items[my_index] = my_item
			Global.refresh_inventory.emit()
			Global.held_item = ""
			
			print("on click done:")
			print("my item = ", my_item)
			print("global held = ", Global.held_item)
			print("===========================================")

func fill(drop_name : String):
	print("FILL")
	my_item = drop_name
	Global.all_held_items[my_index] = my_item
	Global.refresh_inventory.emit()
	print("Now my item = ", my_item)
