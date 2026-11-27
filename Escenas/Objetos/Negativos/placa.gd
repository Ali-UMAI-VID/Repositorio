extends Item
class_name PlacaItem
@onready var sonido_placa = $SonidoPlaca

func _on_boca_tocada():
	Globales.jugador.perder_vida()
	Globales.score_actual -= 50
	if Globales.score_actual < 0:
		Globales.score_actual = 0
	sonido_placa.play()
