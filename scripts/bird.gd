extends Node2D

@onready var shadow = $shadow
var shadow_tween : Tween
@onready var sprite = $Sprite2D
var self_tween : Tween
@onready var area = $Area2D
@export var start_marker : Marker2D

var parent
var markers : Array
var current_mark

var drop_flag : bool = false
var bite_flag : bool = false

func _ready():
	for i in get_parent().get_children():
		if i.name == "markers":
			markers = i.get_children()
			break
	if !markers:
		print("Markers not found")
	
	current_mark = markers.pick_random()
	
	sprite.global_position = start_marker.global_position
	shadow.scale = Vector2(2.5, 2.5)
	shadow.self_modulate = Color("ffffff00")
	
	#area.process_mode = Node.PROCESS_MODE_ALWAYS

func _process(delta):
	if !drop_flag:
		drop()

func drop():
	drop_flag = true
	
	current_mark = markers.pick_random()
	shadow.global_position = current_mark.global_position
	if sprite.global_position != start_marker.global_position:
		self_tween = create_tween()
		self_tween.tween_property(sprite, "global_position", start_marker.global_position, 0.5)
	
	if shadow_tween: shadow_tween.kill()
	
	shadow_tween = create_tween()
	shadow_tween.tween_property(shadow, "scale", Vector2(1, 1), 2.5)
	shadow_tween.set_parallel()
	shadow_tween.tween_property(shadow, "self_modulate", Color("ffffff"), 2.5)
	
	await shadow_tween.finished
	shadow_tween.kill()
	
	if self_tween: self_tween.kill()
	self_tween = create_tween()
	#area.process_mode = Node.PROCESS_MODE_ALWAYS
	self_tween.tween_property(sprite, "global_position", current_mark.global_position, 0.5)
	await self_tween.finished
	#area.process_mode = Node.PROCESS_MODE_DISABLED
	shadow.self_modulate = Color("ffffff00")
	
	drop_flag = false

func _on_area_2d_body_entered(body):
	if body.name == "player":
		if body.has_method("get_pecked"):
			body.get_pecked()
