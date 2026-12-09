extends Area2D

func interact():
	var manager = get_tree().get_first_node_in_group("order_manager")

	if manager != null:
		manager.pickup_order()
