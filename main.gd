extends Node3D

signal game_over

const pipe_set_1 = preload("res://pipe_set_1.tscn")
const pipe_set_2 = preload("res://pipe_set_2.tscn")
const pipe_set_3 = preload("res://pipe_set_3.tscn")

var score = 0
var is_game_over = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Duck.set_physics_process(false)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("quack"):
		$Quack.play()


func _on_pipe_timer_timeout() -> void:
	var pick_pipe_set = randi_range(0,2)
	match pick_pipe_set:
		0:
			var pipe_set = pipe_set_1.instantiate()
			pipe_set.add_to_group("pipes")
			pipe_set.game_over.connect(_on_game_over)
			pipe_set.point.connect(_on_point)
			pipe_set.position = Vector3(8, randf_range(-2,0), 0)
			add_child(pipe_set)
		1:
			var pipe_set = pipe_set_2.instantiate()
			pipe_set.add_to_group("pipes")
			pipe_set.game_over.connect(_on_game_over)
			pipe_set.point.connect(_on_point)
			pipe_set.position = Vector3(8, randf_range(-2,0), 0)
			add_child(pipe_set)
		2:
			var pipe_set = pipe_set_3.instantiate()
			pipe_set.add_to_group("pipes")
			pipe_set.game_over.connect(_on_game_over)
			pipe_set.point.connect(_on_point)
			pipe_set.position = Vector3(8, randf_range(-2,0), 0)
			add_child(pipe_set)

func _on_point():
	score += 1
	$HUD.update_score(score)

func _on_game_over():
	if is_game_over == false:
		$HUD.game_over(score)
		score = 0
		get_tree().call_group("pipes", "queue_free")
		$PipeTimer.stop()
		is_game_over = true
		$JingleBells.stop()


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("duck") && is_game_over == false:
		$HUD.game_over(score)
		score = 0
		get_tree().call_group("pipes", "queue_free")
		$PipeTimer.stop()
		is_game_over = true
		$JingleBells.stop()


func _on_hud_game_start() -> void:
	$PipeTimer.start()
	$Duck.spawn($Spawn.position)
	$Duck.set_physics_process(true)
	$Duck.velocity = Vector3.ZERO
	is_game_over = false
	$JingleBells.play()
	
	var pipe_set = pipe_set_1.instantiate()
	pipe_set.add_to_group("pipes")
	pipe_set.game_over.connect(_on_game_over)
	pipe_set.point.connect(_on_point)
	pipe_set.position = Vector3(4, randf_range(-2,0), 0)
	add_child(pipe_set)

	pipe_set = pipe_set_2.instantiate()
	pipe_set.add_to_group("pipes")
	pipe_set.game_over.connect(_on_game_over)
	pipe_set.point.connect(_on_point)
	pipe_set.position = Vector3(6, randf_range(-2,0), 0)
	add_child(pipe_set)
	
	pipe_set = pipe_set_3.instantiate()
	pipe_set.add_to_group("pipes")
	pipe_set.game_over.connect(_on_game_over)
	pipe_set.point.connect(_on_point)
	pipe_set.position = Vector3(8, randf_range(-2,0), 0)
	add_child(pipe_set)


func _on_hud_hat() -> void:
	$Duck/ChristmasyDuck.show()

func _on_hud_no_hat() -> void:
	$Duck/ChristmasyDuck.hide()
