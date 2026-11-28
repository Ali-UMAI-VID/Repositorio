extends Control

#@export_file var escena_skin: String
@export var sonido_boton: AudioStreamPlayer2D
@export_file_path("*.tscn") var escena_skins_path : String
@export_file_path("*.tscn") var escena_nivel_path : String
@export_file_path("*.tscn") var escena_consejos_path : String
#@onready var escena_menu : PackedScene = load(escena_skins_path)
#@onready var escena_nivel : PackedScene = load(escena_nivel_path)
@export var PosJugador : TextureRect

@export var BotonJugar : AnimatedSprite2D
@export var BotonTienda : AnimatedSprite2D
@export var BotonOpciones : AnimatedSprite2D
@export var BotonSalir : AnimatedSprite2D
@onready var sonido_tienda = $SonidoTienda
@onready var ventana_opciones = $PanelContainerOpciones
@onready var jugador_posicion = $PanelContainerOpciones/Textura_opciones/JugadorPosicion
@onready var salir = $PanelContainerOpciones/VBoxContainerOpciones/TabContainer/Salir

@onready var panel_container_opciones = $PanelContainerOpciones
@onready var sonido = $PanelContainerOpciones/VBoxContainerOpciones/TabContainer/Sonido
@onready var master_volumen = AudioServer.get_bus_index("Master")
@onready var música_volumen = AudioServer.get_bus_index("Musica")
@onready var efectos_volumen = AudioServer.get_bus_index("Efectos")
var clic_realizado = false
var mostrando_opciones = false

func _ready():
	get_tree().process_frame
	var posicion = jugador_posicion.get_global_transform_with_canvas().origin
	Input.warp_mouse(posicion)

func _process(_delta):
	if mostrando_opciones and not clic_realizado:
		clic_izquierdo()
		clic_realizado = true

	elif not mostrando_opciones:
		clic_realizado = false

	if PosJugador.position.y == 526:
		BotonJugar.frame = 1
		BotonTienda.frame = 0
		BotonOpciones.frame = 0
		BotonSalir.frame = 0
		if 	Input.is_action_just_pressed("Espacio"):
			sonido_boton.play()
			get_tree().change_scene_to_file(escena_consejos_path)
	
	if PosJugador.position.y == 664.5:
		BotonJugar.frame = 0
		BotonTienda.frame = 1
		BotonOpciones.frame = 0
		BotonSalir.frame = 0
		if 	Input.is_action_just_pressed("Espacio"):
			sonido_tienda.play()
			await get_tree().change_scene_to_file(escena_skins_path)

	if PosJugador.position.y == 803:
		BotonJugar.frame = 0
		BotonTienda.frame = 0
		BotonOpciones.frame = 1
		BotonSalir.frame = 0
		if 	Input.is_action_just_pressed("Espacio"):
			sonido_boton.play()
			mostrando_opciones = true
			ventana_opciones.visible = true
	if PosJugador.position.y == 941.5:
		BotonJugar.frame = 0
		BotonTienda.frame = 0
		BotonOpciones.frame = 0
		BotonSalir.frame = 1
		if 	Input.is_action_just_pressed("Espacio"):
			sonido_boton.play()
			get_tree().quit()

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

func _physics_process(delta):
	if salir.visible == true:
		panel_container_opciones.visible = false
		sonido.visible = true
		mostrando_opciones = false
	
	if Input.is_action_just_pressed("Mov_abajo") and mostrando_opciones == false:
		PosJugador.position.y += 138.5
		#print (PosJugador.position.y)
	if Input.is_action_just_pressed("Mov_arriba") and mostrando_opciones == false:
		PosJugador.position.y -= 138.5
		#print(PosJugador.position)
	#PosJugador.position.x = clamp(PosJugador.position.x,317,555)
	PosJugador.position.y = clamp(PosJugador.position.y,526,941.5)

func _on_button_pressed():
	ventana_opciones.visible = false

func _on_slider_master_vol_value_changed(value):
	AudioServer.set_bus_volume_db(master_volumen, value)
	AudioServer.set_bus_mute(master_volumen, value <= -50)

func _on_slider_music_vol_value_changed(value):
	AudioServer.set_bus_volume_db(música_volumen, value)
	AudioServer.set_bus_mute(música_volumen, value <= -50)

func _on_slider_efectos_vol_value_changed(value):
	AudioServer.set_bus_volume_db(efectos_volumen, value)
	AudioServer.set_bus_mute(efectos_volumen, value <= -50)
