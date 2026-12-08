extends Control

func _ready() -> void:
	$LevelsPanel.visible = false
	$SettingsPanel.visible = false
	$CoinCounter/Label.text = str(GameManager.total_coins)
	
	# Оновлюємо текст верхнього лічильника в головному меню
	if has_node("Label"):
		$Label.text = str(GameManager.total_coins)
	# Знаходить Label всередині CoinCounter незалежно від вкладеності
	var menu_coin_label = $CoinCounter.find_child("Label", true, false)
	if menu_coin_label:
		menu_coin_label.text = str(GameManager.total_coins)
	
	# Оновлюємо загальний баланс монет на плашці зверху зліва
	# (Якщо Label лежить всередині контейнера, перевір шлях: $CoinCounter/Label або $CoinCounter/HBoxContainer/Label)
	if has_node("CoinCounter/Label"):
		$CoinCounter/Label.text = str(GameManager.total_coins)
	elif has_node("CoinCounter/HBoxContainer/Label"):
		$CoinCounter/HBoxContainer/Label.text = str(GameManager.total_coins)

# --- ГОЛОВНІ КНОПКИ МЕНЮ ---

func _on_play_button_pressed() -> void:
	# Запускає той рівень, до якого дійшов гравець
	var index = clamp(GameManager.current_level - 1, 0, GameManager.levels.size() - 1)
	get_tree().change_scene_to_file(GameManager.levels[index])

func _on_levels_button_pressed() -> void:
	$LevelsPanel.visible = true

func _on_settings_button_pressed() -> void:
	$SettingsPanel.visible = true

func _on_quit_button_pressed() -> void:
	get_tree().quit()

# --- ВІКНО ВИБОРУ РІВНІВ (LevelsPanel) ---

func _on_level_1_btn_pressed() -> void:
	GameManager.current_level = 1
	get_tree().change_scene_to_file(GameManager.levels[2])

func _on_level_2_btn_pressed() -> void:
	GameManager.current_level = 2
	get_tree().change_scene_to_file(GameManager.levels[1])

func _on_level_3_btn_pressed() -> void:
	GameManager.current_level = 3
	get_tree().change_scene_to_file(GameManager.levels[2])

func _on_close_levels_btn_pressed() -> void:
	$LevelsPanel.visible = false

# --- ВІКНО НАЛАШТУВАНЬ (SettingsPanel) ---

func _on_volume_slider_value_changed(value: float) -> void:
	# Керує загальною гучністю звуку в грі (від 0.0 до 1.0)
	AudioServer.set_bus_volume_db(0, linear_to_db(value))

func _on_close_settings_btn_pressed() -> void:
	$SettingsPanel.visible = false
