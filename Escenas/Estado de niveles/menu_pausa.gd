extends Control

#@export var escena_perdiste : PackedScene
#@export var escena_ganaste : PackedScene
@export_file_path("*.tscn") var escena_menu_path : String
@onready var master_volumen = AudioServer.get_bus_index("Master")
@onready var música_volumen = AudioServer.get_bus_index("Musica")
@onready var efectos_volumen = AudioServer.get_bus_index("Efectos")
@onready var tab_container_pausa = $VBoxContainerPausa/TabContainerPausa
@onready var canvas_layer_pausa = $".."

@onready var sonido_pausa = $VBoxContainerPausa/TabContainerPausa/SonidoPausa
@onready var textura_pausa = $Textura_pausa

@onready var salir_pausa = $VBoxContainerPausa/TabContainerPausa/SalirPausa

@onready var posicion_jugador = $PosicionJugador
@onready var jugador_posicion = $Textura_pausa/JugadorPosicion

@onready var flash_animation = $Juego/Flash_animation

@onready var pausa_canvas_layer = $PausaCanvasLayer

@onready var posicion_pausa = $PosicionPausa

@onready var jugar_sprites = $JugarSprites
@onready var opciones_sprites = $OpcionesSprites
@onready var salir_sprites = $SalirSprites


@onready var menu_pausa = $"."


var clic_realizado = false
var mostrando_opciones = false
var pausa: bool = false

func _process(_delta):
	if Globales.mostrando_pausa == true:
		pausa = true
	if Globales.mostrando_pausa == false:
		pausa = false
	if mostrando_opciones == true and not clic_realizado:
		clic_izquierdo()
		clic_realizado = true

	elif not mostrando_opciones:
		clic_realizado = false
	if Globales.mostrando_pausa == true:
		pass
	if menu_pausa.visible == true and Globales.mostrando_pausa == true:
		if Input.is_action_just_pressed("Escape"):
			Globales.mostrando_pausa = false
			menu_pausa.visible = false
	#if Input.is_action_just_pressed("Escape"):
		#pausa = !pausa
		#menu_pausa.visible = Globales.mostrando_pausa


func _physics_process(_delta):
	
	get_tree().paused = pausa
	if posicion_pausa.position.y == 504.0:
		jugar_sprites.frame = 1
		opciones_sprites.frame = 0
		salir_sprites.frame = 0
		if 	Input.is_action_just_pressed("Espacio"):
			Globales.mostrando_pausa = false
			menu_pausa.visible = false
			pausa = false

	if posicion_pausa.position.y == 602.0:
		#print("modulateee" + str(tab_container.modulate))
		jugar_sprites.frame = 0
		opciones_sprites.frame = 1
		salir_sprites.frame = 0
		
		if 	Input.is_action_just_pressed("Espacio"):
			#get_tree().paused = true
			mostrando_opciones = true
			tab_container_pausa.modulate =Color(1.0, 1.0, 1.0, 1.0)
			sonido_pausa.visible = true
			jugar_sprites.visible = false
			opciones_sprites.visible = false
			salir_sprites.visible = false
			textura_pausa.frame = 1
			_opciones()

	if posicion_pausa.position.y == 700.0:
		jugar_sprites.frame = 0
		opciones_sprites.frame = 0
		salir_sprites.frame = 1
		if 	Input.is_action_just_pressed("Espacio"):
			Globales.mostrando_pausa = false
			get_tree().paused = false
			await get_tree().change_scene_to_file(escena_menu_path)

	if salir_pausa.visible == true:
		tab_container_pausa.modulate =Color(0.0, 0.0, 0.0, 0.0)
		mostrando_opciones = false
		sonido_pausa.visible = false
		jugar_sprites.visible = true
		textura_pausa.frame = 0
		opciones_sprites.visible = true
		salir_sprites.visible = true

	if Input.is_action_just_pressed("Mov_abajo") and pausa == true:
		posicion_pausa.position.y += 98.0
		#print (posicion_pausa.position.y)
	if Input.is_action_just_pressed("Mov_arriba") and pausa == true:
		posicion_pausa.position.y -= 98.0
		#print(posicion_pausa.position)
	#PosJugador.position.x = clamp(PosJugador.position.x,317,555)
	posicion_pausa.position.y = clamp(posicion_pausa.position.y,504.0,700.0)

func _opciones():
	await get_tree().process_frame
	var posicion = jugador_posicion.get_global_transform_with_canvas().origin
	Input.warp_mouse(posicion)

func clic_izquierdo():
	var evento = InputEventMouseButton.new()
	evento.button_index = MOUSE_BUTTON_LEFT
	evento.position = get_viewport().get_mouse_position()
	evento.global_position = evento.position
	evento.pressed = true
	Input.parse_input_event(evento)

	evento = InputEventMouseButton.new()
	evento.button_index = MOUSE_BUTTON_LEFT
	evento.position = get_viewport().get_mouse_position()
	evento.global_position = evento.position
	evento.pressed = false
	Input.parse_input_event(evento)

func _on_slider_master_vol_value_changed(value):
	AudioServer.set_bus_volume_db(master_volumen, value)
	AudioServer.set_bus_mute(master_volumen, value <= -50)

func _on_slider_music_vol_value_changed(value):
	AudioServer.set_bus_volume_db(música_volumen, value)
	AudioServer.set_bus_mute(música_volumen, value <= -50)

func _on_slider_efectos_vol_value_changed(value):
	AudioServer.set_bus_volume_db(efectos_volumen, value)
	AudioServer.set_bus_mute(efectos_volumen, value <= -50)
