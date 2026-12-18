extends CharacterBody2D

@export var SPEED = 50.0
@export var nav_agent : NavigationAgent2D

enum PlayerState {
	idle, 
	run, 
	hide, 
	jump, 
	hatch
	}

var current_state : PlayerState = PlayerState.idle
var is_busy : bool = false

@onready var sprite = $sprite

var item : String = "none"
var pecked_marks : Array
var current_peck : Vector2
var peck_tween : Tween
@onready var pecked = $pecked

func _ready():
	current_state = PlayerState.idle
	item = "none"
	sprite.animation_finished.connect(func(): is_busy = false; current_state = PlayerState.idle)
	for i in pecked.get_children():
		pecked_marks.append(i.position)

func _physics_process(_delta):
	if !nav_agent:
		if current_state == PlayerState.jump:
			return
		if current_state == PlayerState.hide:
			return
		
		var direction_x = Input.get_axis("ui_left", "ui_right")
		if direction_x:
			velocity.x = direction_x * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
		
		var direction_y = Input.get_axis("ui_up", "ui_down")
		if direction_y:
			velocity.y = direction_y * SPEED
		else:
			velocity.y = move_toward(velocity.y, 0, SPEED)
	else:
		if !nav_agent.is_navigation_finished():
			var nav_point_direction = (nav_agent.get_next_path_position() - global_position).normalized()
			velocity = nav_point_direction * SPEED 
		else:
			velocity = Vector2.ZERO
	move_and_slide()

func _process(_delta):
	if is_busy:
		return
	
	if velocity == Vector2.ZERO:
		if current_state == PlayerState.hide or current_state == PlayerState.jump:
			pass
		else:
			current_state = PlayerState.idle
	else:
		current_state = PlayerState.run
	
	set_animation()

func _unhandled_input(event):
	if event.is_action_pressed("ui_hide"):
		if !is_busy:
			current_state = PlayerState.hide
			is_busy = true
			set_animation()

func set_animation():
	match current_state:
		PlayerState.idle:
			sprite.play("idle")
			sprite.rotation = 0.0
		PlayerState.run:
			sprite.play("up")
			if abs(velocity.x) > abs(velocity.y): #more x than y
				if velocity.x > 0:
					sprite.rotation_degrees = 90.0 #right
				else:
					sprite.rotation_degrees = -90.0 #left
			else: #more y than x
				if velocity.y > 0:
					sprite.rotation_degrees = 180.0 #down
				else:
					sprite.rotation_degrees = 0.0 #up
		PlayerState.hide:
			sprite.rotation_degrees = 0.0 #up
			sprite.play("hide")
		PlayerState.jump:
			sprite.rotation_degrees = 0.0 #up
			sprite.play("jump")
		PlayerState.hatch:
			pass
	#print("current state: ", current_state)

func get_pecked():
	if current_state == PlayerState.hide:
		return
	
	current_peck = pecked_marks.pick_random()
	current_state = PlayerState.jump
	
	if peck_tween: peck_tween.kill()
	peck_tween = create_tween()
	peck_tween.set_ease(Tween.EASE_IN_OUT)
	peck_tween.set_trans(Tween.TRANS_EXPO)
	peck_tween.tween_property(self, "global_position", self.global_position + current_peck, 0.3)
	await peck_tween.finished
	
	current_state = PlayerState.idle
