extends Node3D

signal point
signal game_over

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x -= 1 * delta


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("duck"):
		point.emit()

func pipe_collision(body):
	if body.is_in_group("duck"):
		game_over.emit()
