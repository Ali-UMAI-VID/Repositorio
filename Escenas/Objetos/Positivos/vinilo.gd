extends Item

class_name Vinilo
@onready var sonido_vinilo = $SonidoVinilo

func _on_boca_tocada():
	Globales.vidas += 2
	sonido_vinilo.play()
