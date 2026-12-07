@tool
extends Node
## Records DockManager release calls into a shared array, which outlives the probe.

var calls:Array = []

func _dock_manager_release(reason:int) -> void:
	calls.append({"reason": reason, "in_tree": is_inside_tree()})
