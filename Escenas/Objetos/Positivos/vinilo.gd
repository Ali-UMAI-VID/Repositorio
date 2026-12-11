extends Item

class_name Vinilo
@onready var sonido_vinilo: AudioStreamPlayer2D = $SonidoVinilo
@onready var collision_vinilo: CollisionShape2D = $CollisionShape2D
@onready var sprite_vinilo: Sprite2D = $SpriteVinilo
@onready var vinilo: Area2D = $"."
var recogido: bool = false

func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.vidas += 2
	
	# Reproducir el sonido
	sonido_vinilo.play()
	
	# Desactivar la colisión
	collision_vinilo.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_vinilo.queue_free()

	await sonido_vinilo.finished

	# Eliminar el Area2D
	vinilo.queue_free()
