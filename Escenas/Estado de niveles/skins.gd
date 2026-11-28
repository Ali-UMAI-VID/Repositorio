extends Control

#@export_file_path("*.tscn") var escena_nivel_path : String
@export var PosJugador : Sprite2D

@export var sonido_boton : AudioStreamPlayer2D

@export_file_path("*.tscn") var escena_menu_path : String
@onready var fondo_skines = $FondoSkines


@export var skin_default : AnimatedSprite2D
@onready var skin_2 = $Skin_2
@onready var skin_3 = $Skin_3
@onready var skin_4 = $Skin_4
@onready var skin_5 = $Skin_5
@onready var skin_6 = $Skin_6
@onready var cantidad_monedas = $CantidadMonedas
@onready var sonido_skin_elegida = $SonidoSkinElegida


func _physics_process(delta):
	cantidad_monedas.text = str(Globales.game_data["monedas"])
	##Cambiar de skin
	###  skin 1  #######
	if Globales.game_data["skin_actual"] == 1:
		skin_default.frame = 0

	else: skin_default.frame = 1

	if PosJugador.position.x == skin_default.position.x:
		if Input.is_action_just_pressed("Espacio"):
			sonido_skin_elegida.play()
			Globales.game_data["skin_actual"] = 1



	###  skin 2  #######
		
	if Globales.game_data["skin_2"] == false:
		if PosJugador.position.x == skin_2.position.x and PosJugador.position.y == skin_2.position.y:
			skin_2.frame = 1
			if Input.is_action_pressed("Espacio") and Globales.game_data["monedas"] >= 2000:
				Globales.game_data["monedas"] -= 2000
				Globales.game_data["skin_2"] = true
				
		else:	skin_2.frame = 0

	if Globales.game_data["skin_2"] == true:
		skin_2.frame = 2
		if PosJugador.position.x == skin_2.position.x and PosJugador.position.y == skin_2.position.y:
			if Input.is_action_just_pressed("Espacio"):
				sonido_skin_elegida.play()
				Globales.game_data["skin_actual"] = 2

	if Globales.game_data["skin_actual"] == 2:
		skin_2.frame = 3
		



	###  skin 3  #######

		
	if Globales.game_data["skin_3"] == false:
		if PosJugador.position.x == skin_3.position.x and PosJugador.position.y == skin_3.position.y:
			skin_3.frame = 1
			if Input.is_action_pressed("Espacio") and Globales.game_data["monedas"] >= 2200:
				Globales.game_data["monedas"] -= 2200
				Globales.game_data["skin_3"] = true
				
		else:	skin_3.frame = 0

	if Globales.game_data["skin_3"] == true:
		skin_3.frame = 2
		if PosJugador.position.x == skin_3.position.x and PosJugador.position.y == skin_3.position.y:
			if Input.is_action_just_pressed("Espacio"):
				sonido_skin_elegida.play()
				Globales.game_data["skin_actual"] = 3

	if Globales.game_data["skin_actual"] == 3:
		skin_3.frame = 3
	
	###  skin 4  #######
	#print(PosJugador.position.y)
	if Globales.game_data["skin_4"] == false:
		if PosJugador.position.x == skin_4.position.x and PosJugador.position.y == skin_4.position.y:
			skin_4.frame = 1
			if Input.is_action_pressed("Espacio") and Globales.game_data["monedas"] >= 2400:
				Globales.game_data["monedas"] -= 2400
				Globales.game_data["skin_4"] = true
				
		else:	skin_4.frame = 0

	if Globales.game_data["skin_4"] == true:
		skin_4.frame = 2
		if PosJugador.position.x == skin_4.position.x and PosJugador.position.y == skin_4.position.y:
			if Input.is_action_just_pressed("Espacio"):
				sonido_skin_elegida.play()
				Globales.game_data["skin_actual"] = 4

	if Globales.game_data["skin_actual"] == 4:
		skin_4.frame = 3
	
	###  skin 5  #######

	if Globales.game_data["skin_5"] == false:
		if PosJugador.position.x == skin_5.position.x and PosJugador.position.y == skin_5.position.y:
			skin_5.frame = 1
			if Input.is_action_pressed("Espacio") and Globales.game_data["monedas"] >= 2600:
				Globales.game_data["monedas"] -= 2600
				Globales.game_data["skin_5"] = true
				
		else:	skin_5.frame = 0

	if Globales.game_data["skin_5"] == true:
		skin_5.frame = 2
		if PosJugador.position.x == skin_5.position.x and PosJugador.position.y == skin_5.position.y:
			if Input.is_action_just_pressed("Espacio"):
				sonido_skin_elegida.play()
				Globales.game_data["skin_actual"] = 5

	if Globales.game_data["skin_actual"] == 5:
		skin_5.frame = 3

	
	
	###  skin 6  #######

	if Globales.game_data["skin_6"] == false:
		if PosJugador.position.x == skin_6.position.x and PosJugador.position.y == skin_6.position.y:
			skin_6.frame = 1
			if Input.is_action_pressed("Espacio") and Globales.game_data["monedas"] >= 2800:
				Globales.game_data["monedas"] -= 2800
				Globales.game_data["skin_6"] = true
				
		else:	skin_6.frame = 0

	if Globales.game_data["skin_6"] == true:
		skin_6.frame = 2
		if PosJugador.position.x == skin_6.position.x and PosJugador.position.y == skin_6.position.y:
			if Input.is_action_just_pressed("Espacio"):
				sonido_skin_elegida.play()
				Globales.game_data["skin_actual"] = 6

	if Globales.game_data["skin_actual"] == 6:
		skin_6.frame = 3
	
	
	
	
	
	
	
	
	
	
	
	
	if Input.is_action_just_pressed("Mov_derecha"):
		#print(PosJugador.position.x)
		if PosJugador.position.x == 972 and PosJugador.position.y == 1000:
			return
		PosJugador.position.x += 535
	if Input.is_action_just_pressed("Mov_izquierda"):
		if PosJugador.position.x == 972 and PosJugador.position.y == 1000:
			return
		PosJugador.position.x -= 535
	if Input.is_action_just_pressed("Mov_abajo"):
		#print(PosJugador.position.y)
		#print(PosJugador.position.x)
		if PosJugador.position.y == 748:
			PosJugador.position.y = 1000
			PosJugador.position.x = 972
		PosJugador.position.y += 369
		
	if Input.is_action_just_pressed("Mov_arriba"):
		#print(PosJugador.position.y)
		#print(PosJugador.position.x)
		if PosJugador.position.y == 1000:
			PosJugador.position.y = 748
			PosJugador.position.x = 961
			PosJugador.position.y += 381
		PosJugador.position.y -= 381
	
	if PosJugador.position.y == 1000:
		PosJugador.modulate = 0
		PosJugador.position.x = 961

		fondo_skines.frame =1
		if Input.is_action_pressed("Espacio"):
			sonido_boton.play()
			get_tree().change_scene_to_file(escena_menu_path)
	if PosJugador.position.y < 1000:
		PosJugador.modulate = -1
		fondo_skines.frame = 0
		

	PosJugador.position.x = clamp(PosJugador.position.x,426,1496)#426c795
	PosJugador.position.y = clamp(PosJugador.position.y,367,1000)
