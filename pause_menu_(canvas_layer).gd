extends CanvasLayer

@onready var continuar = $Control/CenterContainer/PanelContainer/VBoxContainer/Continuar
@onready var sair = $Control/CenterContainer/PanelContainer/VBoxContainer/Sair

func _enter_tree():
	process_mode = Node.PROCESS_MODE_ALWAYS

func _ready():
	hide()

	continuar.pressed.connect(retomar_jogo)
	sair.pressed.connect(sair_jogo)

func _unhandled_input(event):
	if event.is_action_pressed("ui_cancel"):
		if get_tree().paused:
			retomar_jogo()
		else:
			pausar_jogo()

		get_viewport().set_input_as_handled()

func pausar_jogo():
	show()
	get_tree().paused = true

func retomar_jogo():
	get_tree().paused = false
	hide()

func sair_jogo():
	get_tree().paused = false
	get_tree().quit()
