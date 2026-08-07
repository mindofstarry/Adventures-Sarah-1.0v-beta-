extends Node

var items: Array = []
signal inventory_updated

func add_item(item_name: String) -> void:
	items.append(item_name)
	inventory_updated.emit() 
