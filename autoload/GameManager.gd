extends Node

var total_coins: int = 0      # Загальний баланс монет у головному меню
var level_coins: int = 0      # Монети, зібрані за поточний забіг
var current_level: int = 1    # Номер поточного відкритого рівня (починаємо з 1)

# Список усіх рівнів гри по порядку (перевір точні назви своїх файлів!)
var levels: Array[String] = [
	"res://levels/level_01.tscn",
	"res://levels/level_02.tscn",
	"res://levels/level_03.tscn"
]

func add_coin() -> void:
	level_coins += 1

# Викликається при дотику до прапора фінішу
func complete_level() -> void:
	total_coins += level_coins
	level_coins = 0
	
	# Перемикаємо прогрес на наступний рівень (якщо не останній)
	if current_level < levels.size():
		current_level += 1

# Викликається при смерті на шипах або виході в меню без проходження
func reset_level_coins() -> void:
	level_coins = 0
