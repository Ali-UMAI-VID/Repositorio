extends Item
class_name Puchito
@onready var puchos = $"."
@onready var sprite_puchos = $SpritePuchos
@onready var collision_puchos = $CollisionPuchos
@onready var sonido_puchos = $SonidoPuchos

var recogido:bool = false

func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.pucho = true
	Globales.timer += 3
	# Reproducir el sonido
	sonido_puchos.play()
	
	# Desactivar la colisión
	collision_puchos.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_puchos.queue_free()

	await sonido_puchos.finished

	# Eliminar el Area2D
	puchos.queue_free()
