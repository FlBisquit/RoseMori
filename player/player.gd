extends CharacterBody3D


const SPEED = 6.5
const JUMP_VELOCITY = 5.5
var SENSETIVITY = 0.003
var push_force = 5.0
var knockback: Vector3
@onready var holding_point: Node3D = $"head/Camera3D/RayCast3D/holding point"
var dead = false
@export var ghost_max_distance = 15.0
@onready var crack: AudioStreamPlayer = $crack
@onready var seizure_timer: Timer = $Control/seizure/Timer
@onready var seizure: TextureRect = $Control/seizure

@onready var r_key: Sprite2D = $Control/RKey
@onready var use: Sprite2D = $Control/Use

@onready var cursor: RayCast3D = $head/Camera3D/RayCast3D
@onready var drop_pose: Node3D = $head/Camera3D/drop_pose

@onready var cog: Node3D = $head/Camera3D/cog
var holding_cog = false

@onready var viewmodel_animation_player: AnimationPlayer = $head/Camera3D/viewpoint_zombie/AnimationPlayer
@onready var viewpoint_zombie: Node3D = $head/Camera3D/viewpoint_zombie
@onready var viewpoint_ghost: Node3D = $head/Camera3D/viewpoint_ghost

var dummy_scene = "res://player/dummy.tscn"

@onready var camera: Camera3D = $head/Camera3D
@onready var head = $head

var current_char = true
@onready var ghost_vision: ColorRect = $Control/ghost_vision

var body_cords: Vector3
var body_rots

func interact():
	if cursor.is_colliding():
		var col = cursor.get_collider()
		var target = col.get_parent()
		print(target.name)
		print(target.get_groups())
		if target.has_method("interact"):
			target.interact()
		if target.is_in_group("pickupable") or col.is_in_group("pickupable"):
			print("cog")
			holding_cog = true
			#target.queue_free()
			col.queue_free()
			cog.visible = true

func looking_at_useable():
	use.visible = false
	if !cursor.is_colliding():
		return
	
	var col = cursor.get_collider()
	if col == null:
		return
		
	var target = col.get_parent()
	if col.is_in_group("pickupable"):
		use.visible = true
	elif target != null:
		if target.is_in_group("pickupable") or target.has_method('interact'):
			use.visible = true

func die():
	#if dead:
		#return
	dead = true
	if has_node("rooted"):
		$rooted.pulsating()
	var scene = load("res://player/rooted.tscn")
	var instantiate = scene.instantiate()
	instantiate.pulsating()
	add_child(instantiate)
	crack.play()
	await crack.finished
	if is_inside_tree():
		get_tree().reload_current_scene()
func seizure_():
	seizure.visible = true
	seizure_timer.start()

func _on_timer_timeout() -> void:
	seizure.visible = false
	
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		head.rotate_y(-event.relative.x * SENSETIVITY)
		camera.rotate_x(-event.relative.y * SENSETIVITY)
		camera.rotation.x = clamp(camera.rotation.x, deg_to_rad(-60),deg_to_rad(60))
	if Input.is_action_just_pressed("interact"):
		interact()
	if Input.is_action_just_pressed("drop"):
		drop_cog()
func _ready() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	camera.wake_up()
func drop_cog():
	if !holding_cog:
		return
	var cog_scene = load("res://entities/cog.tscn")
	var instantiate = cog_scene.instantiate()
	$"..".add_child(instantiate)
	instantiate.global_position = drop_pose.global_position
	holding_cog = false
	cog.visible = false
	
func constrain_ghost():
	var offset = global_position - body_cords
	if offset.length() > ghost_max_distance:
		global_position = body_cords + offset.normalized() * ghost_max_distance

func zombie_holder(delta):
	if not is_on_floor():
		velocity += get_gravity() * delta * 1.1
	velocity.y += knockback.y
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		viewmodel_animation_player.current_animation = "walk"
		camera.shake_pos(0.03,0.1)
	else:
		viewmodel_animation_player.current_animation = "idle"
	var target_velocity = direction * SPEED
	velocity.x = target_velocity.x + knockback.x
	velocity.z = target_velocity.z + knockback.z	

func ghost_holder(delta):
	if Input.is_action_pressed("ui_accept"):
		position.y += 0.1
	if Input.is_action_pressed("crouch"):
		position.y -= 0.1
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction = (head.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		viewmodel_animation_player.current_animation = "walk"
		camera.shake_pos(0.03,0.1)
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		viewmodel_animation_player.current_animation = "idle"
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.y = move_toward(velocity.y, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

func switch_char():
	if Input.is_action_just_pressed("switch_characters"):
		await camera.close_eyes()
		viewpoint_zombie.visible = !viewpoint_zombie.visible
		viewpoint_ghost.visible = !viewpoint_ghost.visible
		ghost_vision.visible = !ghost_vision.visible 
		current_char = !current_char
		camera.wake_up()
		remember_body_pos()

func remember_body_pos():
	if !current_char:
		body_cords = Vector3(position.x,position.y,position.z)
		body_rots = Vector3(rotation.x, rotation.y,0.0)
		var instantiate = load(dummy_scene).instantiate()
		set_collision_mask_value(2, false)
		get_parent().add_child(instantiate)
		instantiate.position = position
		instantiate.rotation.y = head.rotation.y
	if current_char:
		position = body_cords 
		rotation = body_rots
		set_collision_mask_value(2, true)
		var dummy = get_parent().get_node_or_null("dummy")
		if dummy:
			position = dummy.position
			head.rotation.y = dummy.rotation.y
			dummy.queue_free()
func _physics_process(delta: float) -> void:
	if dead:
		return
	switch_char()
	looking_at_useable()
	if not is_inside_tree():
		return
	if current_char:
		zombie_holder(delta)
	else:
		ghost_holder(delta)
		constrain_ghost()
	
	move_and_slide()
	knockback = knockback.move_toward(Vector3.ZERO, 20.0 * delta)
	for i in get_slide_collision_count():
		var coll = get_slide_collision(i)
		var body = coll.get_collider()
		if body is RigidBody3D:
			var push_dir = - coll.get_normal()
			body.apply_central_force(push_dir * push_force)
