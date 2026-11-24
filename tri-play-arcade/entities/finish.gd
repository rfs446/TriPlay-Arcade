extends Area2D

@export var next_level: PackedScene

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Player":
		print("Рівень пройдено! Зібрано монет: ", GameManager.coins)
		if next_level != null:
			# Перехід на наступний рівень (call_deferred безпечно змінює сцену)
			get_tree().change_scene_to_packed.call_deferred(next_level)
		else:
			# Якщо це останній рівень — поки просто перезапускаємо або показуємо меню перемоги
			print("Вітаємо! Ви пройшли всі рівні!")
			GameManager.coins = 0
			get_tree().reload_current_scene.call_deferred()
