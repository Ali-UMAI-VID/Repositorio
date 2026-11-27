extends CharacterBody2D

class_name Jugador

@export var gravedad : float = 15
#@export var animacion_lengua : AnimationPlayer
@export var area_boca : Area2D
@export var timer_inv : Timer
@onready var maquina_estado : MaquinaEstado = $MaquinaEstado
@onready var skin_boca_pt_baja = $SkinBocaPtBaja
@export var bocaptarriba : AnimatedSprite2D
var vida : float = 3

func _ready():
	Globales.jugador = self

func _physics_process(delta):
	skin_boca_pt_baja.frame = Globales.game_data["skin_actual"] - 1
	if Globales.vidas >= 4:
		Globales.vidas = 4

	if Globales.vidas <= 0:
		Globales.vidas = 0

	global_position.x = clamp(global_position.x,164,1229)

var invencible : bool = false

func perder_vida():
	if invencible: return
	Globales.vidas -= 1
	invencible = true
	bocaptarriba.modulate = Color(1,1,1,0.5)
	modulate = Color(1,1,1,0.5)
	timer_inv.start()

func _on_timer_invencible_timeout():
	invencible = false
	bocaptarriba.modulate = Color(1,1,1,1)
	modulate = Color(1,1,1,1)

func actualizar_colision():
	if Globales.velocidad == 1500:
		collision_mask = 1
	elif Globales.velocidad == 300:
		collision_mask = 3
	else:
		collision_mask = 3








func _on_area_boca_area_entered(area):
	if area.is_in_group("marihuana"):
		Globales.colision_jug = true
		maquina_estado.transcicionar("EstadoRapido")
		
	elif area.is_in_group("esposas"):
		Globales.colision_jug = true
		maquina_estado.transcicionar("EstadoLento")
		
	elif area.is_in_group("pimienta"):
		Globales.colision_jug = true
		maquina_estado.transcicionar("EstadoQuieto")

	if area is Item:
		area._on_boca_tocada()

		if not area.enemigo:
			area.queue_free()
