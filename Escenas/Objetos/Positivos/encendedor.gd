extends Item
class_name Encendedor
@onready var encendedor_area = $"."
@onready var sprite_encendedor = $SpriteEncendedor
@onready var collision_encendedor = $CollisionEncendedor
@onready var sonido_encendedor = $SonidoEncendedor
var recogido: bool = false


func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	Globales.score_actual += 10
	if Globales.pucho == true:
		Globales.score_actual += 60
		Globales.pucho = false
	# Reproducir el sonido
	sonido_encendedor.play()
	
	# Desactivar la colisión
	collision_encendedor.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_encendedor.queue_free()

	await sonido_encendedor.finished

	# Eliminar el Area2D
	encendedor_area.queue_free()
