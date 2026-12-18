extends Node2D

@onready var path_follow = $Path2D/PathFollow2D
var speed_scale : float = 0.02

@onready var npc = $Path2D/PathFollow2D/Npc
var is_moving : bool = true

@onready var camera = $player/Camera2D
var camera_tween : Tween
var new_zoom : Vector2

func _ready():
	npc.moving.connect(moving_changed)
	camera.zoom = Vector2(4.0, 4.0)

func _process(delta):
	if is_moving:
		path_follow.progress_ratio += delta * speed_scale

func moving_changed(value : bool):
	is_moving = value
	
	match value:
		true:
			new_zoom = Vector2(4.0, 4.0)
		false:
			new_zoom = Vector2(6.0, 6.0)
	
	if camera_tween:
		camera_tween.kill()
	
	camera_tween = create_tween() \
		.set_ease(Tween.EASE_IN_OUT) \
		.set_trans(Tween.TRANS_QUAD)
	
	camera_tween.tween_property(camera, "zoom", new_zoom, 1.0)
