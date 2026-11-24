extends AnimatableBody2D

# На скільки пікселів платформа зміститься від стартової точки
# Наприклад: x = 200, y = 0 (їде на 200 пікселів вправо)
# Або: x = 0, y = -150 (їде на 150 пікселів вгору)
@export var move_offset: Vector2 = Vector2(200, 0)

# Час у секундах на шлях в один бік (чим менше число, тим швидше рухається)
@export var duration: float = 2.0

func _ready() -> void:
	# Створюємо нескінченний плавний цикл руху туди-сюди
	var tween := create_tween().set_loops()
	
	# Налаштовуємо плавне прискорення та гальмування на краях маршруту
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_IN_OUT)
	
	# Їдемо до кінцевої точки
	tween.tween_property(self, "position", position + move_offset, duration)
	# Повертаємося назад на стартову позицію
	tween.tween_property(self, "position", position, duration)
