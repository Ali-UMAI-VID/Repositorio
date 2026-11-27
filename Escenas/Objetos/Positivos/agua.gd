extends Item

class_name Agua
@onready var sonido_agua = $SonidoAgua

func _on_boca_tocada():
	Globales.score_actual += 20
	sonido_agua.play()
