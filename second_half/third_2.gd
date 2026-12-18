extends Node2D
@onready var snow = $player/snow
@onready var rain = $player/rain
@onready var petals = $player/petals
@onready var leaves = $player/leaves
@onready var hue = $player/hue
@onready var sky = $sky
@onready var timer = $sky/Timer
@onready var time_label = $hud/MarginContainer/time/time_label

var hue_tween : Tween
var sky_tween : Tween

func _ready():
	snow.emitting = false
	rain.emitting = false
	petals.emitting = false
	leaves.emitting = false
	hue.color = Color(0.0, 0.0, 0.0, 0.0)
	sky.color = Color(0.0, 0.0, 0.0, 0.0)

func _process(delta):
	if snapped(12 - timer.time_left, 1) != 12:
		time_label.text = str(snapped(12 - timer.time_left, 1)) + ":00"
	else:
		time_label.text = "0:00"

func set_weather(season: String):
	snow.emitting = false
	rain.emitting = false
	petals.emitting = false
	leaves.emitting = false
	
	if hue_tween:
		hue_tween.kill()
	hue_tween = create_tween()
	
	match season:
		"snow":
			snow.emitting = true
			hue_tween.tween_property(hue, "color", Color(0.459, 0.851, 1.0, 0.314), 0.5)
		"rain":
			rain.emitting = true
			hue_tween.tween_property(hue, "color", Color(0.396, 0.651, 0.722, 0.314), 0.5)
		"petals":
			petals.emitting = true
			hue_tween.tween_property(hue, "color", Color(1.0, 0.659, 0.859, 0.314), 0.5)
		"leaves":
			leaves.emitting = true
			hue_tween.tween_property(hue, "color", Color(0.922, 0.278, 0.0, 0.196), 0.5)

func _on_snow_body_entered(body):
	if body.name == "player":
		set_weather("snow")

func _on_rain_body_entered(body):
	if body.name == "player":
		set_weather("rain")

func _on_petals_body_entered(body):
	if body.name == "player":
		set_weather("petals")

func _on_leaves_body_entered(body):
	if body.name == "player":
		set_weather("leaves")

func _on_timer_timeout():
	if sky_tween:
		sky_tween.kill()
	
	sky_tween = create_tween()
	
	match sky.color:
		Color(0.0, 0.0, 0.0, 0.0):
			sky_tween.tween_property(sky, "color", Color(0.0, 0.0, 0.0, 0.392), 0.5)
		Color(0.0, 0.0, 0.0, 0.392):
			sky_tween.tween_property(sky, "color", Color(0.0, 0.0, 0.0, 0.0), 0.5)
