class_name KlvState
extends Node
## One state of a KlvStateMachine. Add it as a child of the machine and override
## the methods you need. The node's name is the state's name.

var machine: KlvStateMachine
## The node this machine drives (the machine's [member KlvStateMachine.actor]).
var actor: Node


func enter(_message: Dictionary) -> void:
	pass


func exit() -> void:
	pass


## Return false to refuse leaving, for example in the middle of an attack.
func can_exit(_next: StringName) -> bool:
	return true


## Return false to refuse entering, for example while on cooldown.
func can_enter(_previous: StringName) -> bool:
	return true


func update(_delta: float) -> void:
	pass


func physics_update(_delta: float) -> void:
	pass


func handle_input(_event: InputEvent) -> void:
	pass


func transition_to(next: StringName, message: Dictionary = {}) -> bool:
	return machine != null and machine.transition_to(next, message)
