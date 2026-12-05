
extends CanvasLayer

func _ready() -> void:
	pass
	
func _process(_delta: float) -> void:
	$Label.text = "Монети:" + str(GameManager.total_coins + GameManager.level_coins)

func _on_menu_button_pressed() -> void:
	GameManager.reset_level_coins()
	get_tree().change_scene_to_file("res://ui/main_menu.tscn")
