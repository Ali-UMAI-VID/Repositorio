extends Item
class_name Disco
@onready var sonido_disco: AudioStreamPlayer2D = $SonidoDisco
var recogido: bool = false
@onready var disco: Area2D = $"."
@onready var sprite_disco: Sprite2D = $SpriteDisco
@onready var colision_disco: CollisionShape2D  = $ColisionDisco


func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.vidas += 1
	
	# Reproducir el sonido
	sonido_disco.play()
	
	# Desactivar la colisión
	colision_disco.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_disco.queue_free()

	await sonido_disco.finished

	# Eliminar el Area2D
	disco.queue_free()
