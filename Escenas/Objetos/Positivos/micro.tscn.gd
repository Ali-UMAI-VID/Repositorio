extends Item
@onready var micro_escena = $"."
@onready var sprite_microfono = $SpriteMicrofono
@onready var collision_microfono = $CollisionMicrofono
@onready var sonido_microfono = $SonidoMicrofono
var recogido: bool = false


func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.score_actual += 30
	# Reproducir el sonido
	sonido_microfono.play()
	
	# Desactivar la colisión
	collision_microfono.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_microfono.queue_free()

	await sonido_microfono.finished

	# Eliminar el Area2D
	micro_escena.queue_free()
