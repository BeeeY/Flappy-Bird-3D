extends CanvasLayer

signal game_start
signal hat
signal no_hat

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_start_pressed() -> void:
	$ColorRect.hide()
	$Title.hide()
	$Start.hide()
	$FinalScore.hide()
	$CheckBox.hide()
	$Score.text = "0"
	$Score.show()
	game_start.emit()
	
func game_over(score):
	$Score.hide()
	$FinalScore.text = "Score: " + str(score)
	$FinalScore.show()
	$Start.text = "Try Again?"
	$Start.show()
	$ColorRect.show()
	$CheckBox.show()

func update_score(score):
	$Score.text = str(score)

func _on_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on == true:
		hat.emit()
	else:
		no_hat.emit()
