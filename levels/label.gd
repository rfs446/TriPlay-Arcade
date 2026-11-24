extends Label

func _process(_delta: float) -> void:
	text = "Монети: " + str(GameManager.coins)
