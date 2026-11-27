extends Item
class_name Disco
@onready var sonido_disco = $SonidoDisco

func _on_boca_tocada():
	Globales.vidas += 1
	sonido_disco.play()
