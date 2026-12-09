extends Area2D

func interact():
	var manager = get_tree().get_first_node_in_group("order_manager")

	if manager == null:
		return

	if manager.carrying_order:
		manager.deliver_order(self)
	else:
		manager.request_order(self)
