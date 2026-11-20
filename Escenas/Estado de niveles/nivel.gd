extends Node2D
#@export var escena_perdiste : PackedScene
#@export var escena_ganaste : PackedScene
@export_file_path("*.tscn") var escena_perdiste_path : String
@export_file_path("*.tscn") var escena_ganaste_path : String
@onready var flash_animation = $Juego/Flash_animation

@onready var interfaz = $Fondo/Interfaz
@onready var fondo_de_juego = $"Juego/Fondo de juego"
@onready var boca_pt_arriba = $Juego/BocaPtArriba
@onready var jugador = $Juego/Jugador


func _ready():
	jugador.add_child(boca_pt_arriba)
	
	print("Nivel: " + str(Globales.nivel))
	print("sesion:"  + str(Globales.game_data["sesion_juego"]))
	Globales.timer = 30
	Globales.nivel_escena = self

func _on_area_muerte_body_entered(body):
	if body is Enemigo:
		body.queue_free()

func _process(delta):
	if Globales.nivel > 3:
		Globales.nivel = 1
	boca_pt_arriba.position.x = jugador.position.x
	
	boca_pt_arriba.frame = jugador.skin_boca_pt_baja.frame

	if Globales.nivel == 1:
		fondo_de_juego.frame = 0
		interfaz.frame = 0
	if Globales.nivel == 2:
		fondo_de_juego.frame = 1
		interfaz.frame = 1
	if Globales.nivel == 3:
		fondo_de_juego.frame = 2
		interfaz.frame = 2
	
	if Globales.flashbang == true and Globales.vidas > 0:
		flash_animation.play("flashes_nivel")
		await flash_animation.animation_finished
		Globales.flashbang = false
	Globales.timer -= delta
	if Globales.timer <= 0:
		#print("xd")
		Globales.marihuana_fondo == false
		Globales.flashbang == false
		get_tree().change_scene_to_file(escena_ganaste_path)
	if Globales.vidas <= 0:
		Globales.marihuana_fondo == false
		Globales.flashbang == false
		get_tree().change_scene_to_file(escena_perdiste_path)

	if Globales.marihuana_fondo == true:
		flash_animation.play("marihuana")
		await flash_animation.animation_finished
		flash_animation.stop()
		Globales.marihuana_fondo = false

var tiempo_flash = 2
	
func flash_yuta():
	Globales.marihuana_fondo = false
	#Globales.menos_velo = true
	#Globales.velo_jug = false
	flash_animation.animation_finished
	flash_animation.play("flashes_esposa")
	await get_tree().create_timer(tiempo_flash).timeout
	flash_animation.stop()
