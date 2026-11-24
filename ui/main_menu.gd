extends Control

# Посилання на наші панелі
@onready var levels_panel: Panel = $LevelsPanel
@onready var settings_panel: Panel = $SettingsPanel

func _ready() -> void:
	# Ховаємо вікна при запуску меню
	levels_panel.hide()
	settings_panel.hide()

# --- ГОЛОВНІ КНОПКИ ---
func _on_play_button_pressed() -> void:
	GameManager.coins = 0
	get_tree().change_scene_to_file("res://levels/level_0.tscn")
func _on_button_level_2_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_02.tscn")

func _on_button_level_3_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_03.tscn")
func _on_levels_button_pressed() -> void:
	levels_panel.show()

func _on_settings_button_pressed() -> void:
	settings_panel.show()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

# --- ВКЛАДКА РІВНІВ ---
func _on_level_1_btn_pressed() -> void:
	GameManager.coins = 0
	get_tree().change_scene_to_file("res://levels/level_0.tscn")

func _on_level_2_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_02.tscn")
	#print("Рівень 2 ще в розробці!")
func _on_level_3_btn_pressed() -> void:
	get_tree().change_scene_to_file("res://levels/level_03.tscn")
	

func _on_close_levels_btn_pressed() -> void:
	levels_panel.hide()

# --- СИСТЕМНІ НАЛАШТУВАННЯ ---
func _on_fullscreen_check_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_volume_slider_value_changed(value: float) -> void:
	# Змінює загальну гучність усієї гри (Master шина)
	var bus_idx = AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus_idx, linear_to_db(value))

func _on_close_settings_btn_pressed() -> void:
	settings_panel.hide()


func _on_button_close_settings_btn_pressed() -> void:
	pass # Replace with function body.
