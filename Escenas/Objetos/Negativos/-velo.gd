extends Item
class_name EsposaEnemigo
@onready var duracion_menos_velo = $DuracionMenosVelo
@export var menos_velo : Timer
var recogido: bool = false
var tiempo_flash = 2
@onready var _velo_escena = $"."

func _on_boca_tocada():

	if recogido:
		return

	recogido = true

	Globales.nivel_escena.flash_yuta()

	# Eliminar el Area2D
	_velo_escena.queue_free()
