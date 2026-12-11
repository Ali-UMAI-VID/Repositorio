extends Item
class_name PlacaItem
@onready var sonido_placa = $SonidoPlaca
var recogido: bool = false
@onready var sprite_placa = $SpritePlaca
@onready var collision_placa = $CollisionPlaca
@onready var placa = $"."

func _on_boca_tocada():

	if recogido:
		return

	recogido = true

	Globales.jugador.perder_vida()
	Globales.score_actual -= 50
	if Globales.score_actual < 0:
		Globales.score_actual = 0
	# Reproducir el sonido
	sonido_placa.play()
	
	# Desactivar la colisión
	collision_placa.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_placa.queue_free()

	await sonido_placa.finished

	# Eliminar el Area2D
	placa.queue_free()
