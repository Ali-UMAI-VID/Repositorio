extends Node2D
#@export var escena_perdiste : PackedScene
#@export var escena_ganaste : PackedScene
@export_file_path("*.tscn") var escena_menu_path : String
@export_file_path("*.tscn") var escena_perdiste_path : String
@export_file_path("*.tscn") var escena_ganaste_path : String

@onready var flash_animation = $Juego/Flash_animation

@onready var Fondo = $Fondo/Interfaz
@onready var fondo_de_juego = $"Juego/Fondo de juego"
@onready var boca_pt_arriba = $Juego/BocaPtArriba
@onready var jugador = $Juego/Jugador
@onready var audio_nivel_1 = $AudioNivel1
@onready var audio_nivel_2 = $AudioNivel2
@onready var audio_nivel_3 = $AudioNivel3

@onready var menu_pausa = $CanvasLayerPausa/MenuPausa
var tiempo_flash = 2

var animacion_en_curso = false
var escena_cambiando = false
var pitch = 1.0

func _ready():

	# Audio según el nivel
	audio_nivel_1.playing = Globales.nivel == 1
	audio_nivel_2.playing = Globales.nivel == 2
	audio_nivel_3.playing = Globales.nivel == 3

	# Agregar boca al jugador
	jugador.add_child(boca_pt_arriba)

	Globales.timer = 30
	Globales.nivel_escena = self

	await get_tree().process_frame

	Globales.jugador.maquina_estado.transcicionar("EstadoNormal")


func _process(delta):
	_actualizar_pitch()

	audio_nivel_1.pitch_scale = pitch
	audio_nivel_2.pitch_scale = pitch
	audio_nivel_3.pitch_scale = pitch

	# Control de pausa
	get_tree().paused = Globales.mostrando_pausa

	if Input.is_action_just_pressed("Mov_abajo") and not Globales.mostrando_pausa:
		menu_pausa.visible = true
		Globales.mostrando_pausa = true

	# Limitar niveles
	if Globales.nivel > 3:
		Globales.nivel = 1

	# Posición y frame de la boca
	boca_pt_arriba.position.x = jugador.position.x
	boca_pt_arriba.frame = jugador.skin_boca_pt_baja.frame

	# Cambiar fondos
	match Globales.nivel:
		1:
			fondo_de_juego.frame = 0
			Fondo.frame = 0

		2:
			fondo_de_juego.frame = 1
			Fondo.frame = 1

		3:
			fondo_de_juego.frame = 2
			Fondo.frame = 2

	# Animaciones
	_controlar_animaciones()

	# Timer
	if not Globales.mostrando_pausa:
		Globales.timer -= delta

	# Victoria
	if Globales.timer <= 0:
		Globales.marihuana_fondo = false
		Globales.flashbang = false
		_cambiar_escena(escena_ganaste_path)

	# Derrota
	if Globales.vidas <= 0:
		Globales.marihuana_fondo = false
		Globales.flashbang = false
		_cambiar_escena(escena_perdiste_path)


func _controlar_animaciones():

	if animacion_en_curso:
		return

	if Globales.flashbang and Globales.vidas > 0:
		_reproducir_animacion("flashes_nivel")
		Globales.flashbang = false

	elif Globales.marihuana_fondo:
		_reproducir_animacion("marihuana")


func _reproducir_animacion(nombre : String):

	if animacion_en_curso:
		return

	animacion_en_curso = true

	flash_animation.play(nombre)

	await flash_animation.animation_finished

	flash_animation.stop()

	animacion_en_curso = false


func _cambiar_escena(ruta : String):

	if escena_cambiando:
		return

	escena_cambiando = true

	get_tree().paused = false

	get_tree().change_scene_to_file(ruta)


func _on_area_muerte_body_entered(body):

	if body is Enemigo:
		body.queue_free()


func flash_yuta():

	Globales.marihuana_fondo = false

	flash_animation.stop()
	flash_animation.play("flashes_esposa")

	await get_tree().create_timer(tiempo_flash).timeout

	flash_animation.stop()


func _actualizar_pitch():
	if Globales.marihuana_fondo:
		pitch = 2.0

	elif Globales.flashes_esposas:
		pitch = 0.67

	else:
		pitch = 1.0
