extends PanelContainer
@onready var master_volumen = AudioServer.get_bus_index("Master")
@onready var música_volumen = AudioServer.get_bus_index("Musica")
@onready var efectos_volumen = AudioServer.get_bus_index("Efectos")
@onready var salir = $VBoxContainer/TabContainer/Salir
@onready var opciones = $"."
@onready var sonido = $VBoxContainer/TabContainer/Sonido

func _physics_process(_delta):
	if salir.visible == true:
		opciones.visible = false
		sonido.visible = true

func _on_slider_master_vol_value_changed(value):
	AudioServer.set_bus_volume_db(master_volumen, value)
	AudioServer.set_bus_mute(master_volumen, value <= -50)

func _on_slider_music_vol_value_changed(value):
	AudioServer.set_bus_volume_db(música_volumen, value)
	AudioServer.set_bus_mute(música_volumen, value <= -50)


func _on_slider_efectos_vol_value_changed(value):
	AudioServer.set_bus_volume_db(efectos_volumen, value)
	AudioServer.set_bus_mute(efectos_volumen, value <= -50)
