extends Item
class_name Agua
@onready var sonido_agua = $SonidoAgua
@onready var agua = $"."
@onready var collision_agua = $CollisionAgua
@onready var sprite_agua = $SpriteAgua
var recogido: bool = false

func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.score_actual += 20
	# Reproducir el sonido
	sonido_agua.play()
	
	# Desactivar la colisión
	collision_agua.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_agua.queue_free()

	await sonido_agua.finished

	# Eliminar el Area2D
	agua.queue_free()
