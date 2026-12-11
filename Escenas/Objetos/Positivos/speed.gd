extends Item
class_name SpeedEnemigo
@onready var jugador : Jugador = get_tree().get_first_node_in_group("jugador")
var recogido:bool = false
@onready var escena_speed = $"."

func _on_boca_tocada():
	if recogido:
		return

	recogido = true

	# Eliminar el Area2D
	escena_speed.queue_free()
