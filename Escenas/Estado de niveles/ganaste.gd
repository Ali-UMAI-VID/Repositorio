extends Control

@export var sonido_boton: AudioStreamPlayer2D
@export_file_path("*.tscn") var escena_menu_path : String
@export_file_path("*.tscn") var escena_nivel_path : String
@export var PosJugador : TextureRect
@onready var animacion_victoria = $Animacion_victoria

@onready var score_txt_1 = $ScoreTxt1
@onready var score_txt_2 = $ScoreTxt2
@onready var score_txt_3 = $ScoreTxt3
@onready var score_txt_4 = $ScoreTxt4
@onready var score_txt_5 = $ScoreTxt5
var ranking = [1,2,3,4,5]
var posiciones_y = [496 , 548, 600, 652, 704]
@onready var animation_final_niveles = $AnimationFinalNiveles
@onready var texto_de_felicitaciones = $"Recompensas/texto de felicitaciones"

func _ready():
	if Globales.nivel == 3:
		animation_final_niveles.play("Animacion_niveles_terminados")
		Globales.game_data["monedas"] += 2000 + (Globales.game_data["sesion_juego"] - 1 ) * 200
		#print(Globales.game_data["monedas"])	
	
	texto_de_felicitaciones.text = "Felicidades, recibiste " + str(Globales.game_data["monedas"]) + " de monedas.
REVISA LA TIENDA!!!!!!"
	if Globales.nivel != 3:
		animation_final_niveles.play("default")

	#print(Globales.score_actual)
	if Globales.game_data["sesion_juego"] <= 5:
		var clave = "score_" + str(Globales.game_data["sesion_juego"])
		Globales.game_data[clave] = Globales.score_actual

	else:
		var indice = Globales.menor_puntaje()

		match indice:
			1: Globales.game_data["nombre_1"] = Globales.nombre_nuevo
			2: Globales.game_data["nombre_2"] = Globales.nombre_nuevo
			3: Globales.game_data["nombre_3"] = Globales.nombre_nuevo
			4: Globales.game_data["nombre_4"] = Globales.nombre_nuevo
			5: Globales.game_data["nombre_5"] = Globales.nombre_nuevo

	Globales.save_game()
	actualizar_posicion_score()

func _process(delta):
	score_txt_1.text = Globales.game_data["nombre_1"] + "                                                  " + str(Globales.game_data["score_1"])
	score_txt_2.text = Globales.game_data["nombre_2"] + "                                                  " + str(Globales.game_data["score_2"])
	score_txt_3.text = Globales.game_data["nombre_3"] + "                                                  " + str(Globales.game_data["score_3"])
	score_txt_4.text = Globales.game_data["nombre_4"] + "                                                  " + str(Globales.game_data["score_4"])
	score_txt_5.text = Globales.game_data["nombre_5"] + "                                                  " + str(Globales.game_data["score_5"])
	actualizar_posicion_score()
	
	if PosJugador.position.x == 993:
		animacion_victoria.frame = 1
		#BotonMenu.frame = 0
		#BotonOpciones.frame = 0
		#BotonSalir.frame = 0
		if 	Input.is_action_pressed("Espacio"):
			Globales.vidas = 3
			Globales.nivel += 1
			#Globales.game_data["score_" + str(Globales.game_data["sesion_juego"])] = 0
			sonido_boton.play()
			Globales.score_actual = 0
			get_tree().change_scene_to_file(escena_nivel_path)
			
	if PosJugador.position.x == 438:
		animacion_victoria.frame = 0
		#BotonMenu.frame = 1
		#BotonOpciones.frame = 0
		#BotonSalir.frame = 0
		if 	Input.is_action_pressed("Espacio"):
			Globales.vidas = 3
			Globales.nivel = 0
			sonido_boton.play()
			Globales.score_actual = 0
			await get_tree().change_scene_to_file(escena_menu_path)
	#if PosJugador.position.y == 747:
	#	BotonRenaudar.frame = 0
	#	BotonMenu.frame = 0
	#	BotonOpciones.frame = 1
	#	BotonSalir.frame = 0
		
		
	#if PosJugador.position.y == 874.5:
	#	BotonRenaudar.frame = 0
	#	BotonMenu.frame = 0
	#	BotonOpciones.frame = 0
	#	BotonSalir.frame = 1
	#	if 	Input.is_action_pressed("Espacio"):
	#		sonido_boton.play()
	#		get_tree().quit()

func _physics_process(delta):
	if Input.is_action_just_pressed("Mov_derecha"):
		PosJugador.position.x = 993.0
		#print (PosJugador.position.y)
	if Input.is_action_just_pressed("Mov_izquierda"):
		PosJugador.position.x = 438.0
		#print(PosJugador.position)
	#PosJugador.position.x = clamp(PosJugador.position.x,317,555)
	#PosJugador.position.y = clamp(PosJugador.position.y,492,874.5)
	
func actualizar_posicion_score():
	var scores = [
		Globales.game_data["score_1"],
		Globales.game_data["score_2"],
		Globales.game_data["score_3"],
		Globales.game_data["score_4"],
		Globales.game_data["score_5"]
	]

	var labels = [
		score_txt_1,
		score_txt_2,
		score_txt_3,
		score_txt_4,
		score_txt_5
	]

	# Ordenamos los índices según el puntaje
	var indices = [0, 1, 2, 3, 4]

	indices.sort_custom(func(a, b):
		return scores[a] > scores[b]
	)

	# Asignamos ranking y posición Y
	for i in range(indices.size()):

		var indice = indices[i]

		ranking[indice] = i + 1

		labels[indice].position.y = posiciones_y[i]
