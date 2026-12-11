extends Item
#var duracion_flash: int = 5
@onready var sprite_porra = $SpritePorra
@onready var collision_porra = $CollisionPorra
@onready var sonido_porra = $SonidoPorra
@onready var porra = $"."

var recogido:bool = false
func _on_boca_tocada():

	if recogido:
		return

	recogido = true

	Globales.jugador.perder_vida()
	Globales.flashbang = true
	Globales.score_actual -= 20
	
	if Globales.score_actual < 0:
		Globales.score_actual = 0
	# Reproducir el sonido
	sonido_porra.play()
	
	# Desactivar la colisión
	collision_porra.set_deferred("disabled", true)

	# Eliminar el sprite
	sprite_porra.queue_free()

	await sonido_porra.finished

	# Eliminar el Area2D
	porra.queue_free()
