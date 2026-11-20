extends Area2D

class_name Item

@export var enemigo : bool

var golpeado: bool

func _physics_process(delta: float) -> void:
	if Globales.nivel == 1:
		position.y += 500 * delta	#velocidad en la que cae el enemigoo
	if Globales.nivel == 2:
		position.y += 800 * delta
	if Globales.nivel == 3:
		position.y += 1000 * delta
	#if enemigo:
		#for body in get_overlapping_areas():
			#if body.name == "AreaBoca" and not golpeado:
				#_on_boca_tocada()
				#golpeado = true

func _on_boca_tocada():
	pass
