
extends Node

var target_npc = null
var pending_order = false
var carrying_order = false
var time_left = 0.0
var deliveries = 0
var order_time = 20.0

const WRONG_DELIVERY_PENALTY = 3.0
const TIME_REDUCTION = 2.0
const MIN_TIME = 5.0
@onready var order_label = $"../UI/OrderLabel"
@onready var delivery_label = $"../UI/DeliveryLabel"
@onready var timer_label = $"../UI/TimerLabel"


func _process(delta):
	if not pending_order and not carrying_order:
		update_ui()
		return

	if pending_order or carrying_order:
		time_left -= delta

	if time_left <= 0:
		time_left = 0
		fail_order()
		return

	update_ui()

	# Atualiza contador continuamente
	delivery_label.text = "ENTREGAS: " + str(deliveries)

func request_order(npc):
	if pending_order or carrying_order:
		return

	target_npc = npc
	pending_order = true
	time_left = order_time

	order_label.text = "Pedido aceito! Vá até o balcão."




func pickup_order():
	if not pending_order:
		order_label.text = "Nenhum Pedido Pendente"
		return

	pending_order = false
	carrying_order = true


	order_label.text = "Pedido retirado! Entregue ao NPC!"



func update_ui():
	# Timer
	if pending_order or carrying_order:
		timer_label.text = "%02d:%02d" % [
		int(time_left) / 60,
		int(time_left) % 60
		]
	else:
		timer_label.text = ""

	# Entregas
	delivery_label.text = "ENTREGAS: " + str(deliveries)

func deliver_order(npc):
	if not carrying_order:
		return

	if npc != target_npc:
		wrong_delivery()
		return

	carrying_order = false

	deliveries += 1
	order_label.text = "Pedido entregue com sucesso!"

	order_time = max(MIN_TIME, order_time - TIME_REDUCTION)

	target_npc = null
	time_left = 0

func wrong_delivery():
	if not carrying_order:
		return

	time_left -= WRONG_DELIVERY_PENALTY

	order_label.text = "CLENTE ERRADO! ele esta ficando impaciente!"

	print("Entrega errada! Tempo restante: ", time_left)

	if time_left <= 0:
		time_left = 0
		fail_order()

func fail_order():
	order_label.text = "TEMPO ESGOTADO! cliente foi embora."

	if is_instance_valid(target_npc):
		target_npc.queue_free()

	target_npc = null
	carrying_order = false
	pending_order = false
	time_left = 0

	await get_tree().create_timer(2.0).timeout

	order_label.text = ""
