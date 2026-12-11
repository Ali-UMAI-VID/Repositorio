extends Estado
class_name EstadoLento
@onready var timer_efectos = $"../TimerEfectos"
@onready var sonido_esposas = $"../../Sonidos/SonidoEsposas"

func entrada():
	Globales.flashes_esposas = true
	sonido_esposas.play()
	timer_efectos.start(3.0)
	#print("Velo lentooooooooooooooooo")
	Globales.velocidad = 300

func salida():
	Globales.flashes_esposas = false
	sonido_esposas.stop()
	timer_efectos.stop()

func _on_timer_efectos_timeout():
	if maquina.estado == self:
		maquina.transcicionar("EstadoNormal")


func _on_area_boca_area_entered(area):
	if area.is_in_group("marihuana"):
		maquina.transcicionar("EstadoRapido")

	elif area.is_in_group("esposas"):
		maquina.transcicionar("EstadoLento")

	elif area.is_in_group("pimienta"):
		maquina.transcicionar("EstadoQuieto")

	if area is Item:
		area._on_boca_tocada()
#
		#if not area.enemigo:
			#area.queue_free()
