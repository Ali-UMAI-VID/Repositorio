extends Item

class_name EsposasEnemigo
@export var Timeresposas: Timer
var recogido : bool = false
@onready var pimienta_congela = $"."

func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	# Eliminar el Area2D
	pimienta_congela.queue_free()
