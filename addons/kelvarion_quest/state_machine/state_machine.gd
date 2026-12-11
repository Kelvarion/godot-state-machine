class_name KlvStateMachine
extends Node
## A finite state machine whose states are child nodes (KlvState).
##
##     StateMachine (KlvStateMachine)
##         Idle (a script that extends KlvState)
##         Walk
##
## Transitions asked for during enter(), exit() or state_changed run right after
## the current one finishes, so states can chain safely.

signal state_changed(previous: StringName, next: StringName)

const MAX_CHAIN := 32

## Empty means the first KlvState child.
@export var initial_state: KlvState
## The node the states act on. Empty means this node's parent.
@export var actor: Node
@export var history_size: int = 16

var current: KlvState
var history: Array[StringName] = []
var time_in_state: float = 0.0

var _busy: bool = false
var _queued: Array = []


func _ready() -> void:
	if actor == null:
		actor = get_parent()
	for child in get_children():
		_adopt(child)
	child_entered_tree.connect(_adopt)
	# Let the actor finish its own _ready() before the first state touches it.
	if actor != null and not actor.is_node_ready():
		await actor.ready
	if current != null:
		return
	var first: KlvState = initial_state if initial_state != null else _first_state()
	if first != null:
		_run(first, {})


func _process(delta: float) -> void:
	if current != null:
		time_in_state += delta
		current.update(delta)


func _physics_process(delta: float) -> void:
	if current != null:
		current.physics_update(delta)


func _unhandled_input(event: InputEvent) -> void:
	if current != null:
		current.handle_input(event)


func current_name() -> StringName:
	return StringName(current.name) if current != null else &""


func get_state(state_name: StringName) -> KlvState:
	return get_node_or_null(NodePath(String(state_name))) as KlvState


## False if there is no such state or a state refused. Asking for the current
## state re-enters it.
func transition_to(next: StringName, message: Dictionary = {}) -> bool:
	var target := get_state(next)
	if target == null:
		push_warning("KlvStateMachine: no state named '%s'." % next)
		return false
	_adopt(target)
	if _busy:
		_queued.append([target, message])
		return true
	if not _allowed(target):
		return false
	_run(target, message)
	return true


## Goes back to the state before this one.
func revert(message: Dictionary = {}) -> bool:
	return not history.is_empty() and transition_to(history[-1], message)


func _allowed(target: KlvState) -> bool:
	if current != null and not current.can_exit(StringName(target.name)):
		return false
	return target.can_enter(current_name())


func _run(target: KlvState, message: Dictionary) -> void:
	_busy = true
	_switch(target, message)
	var chain := 0
	while not _queued.is_empty():
		chain += 1
		if chain > MAX_CHAIN:
			push_error("KlvStateMachine: states keep transitioning to each other; stopped.")
			_queued.clear()
			break
		var entry: Array = _queued.pop_front()
		var queued_state: KlvState = entry[0]
		if _allowed(queued_state):
			var queued_message: Dictionary = entry[1]
			_switch(queued_state, queued_message)
	_busy = false


func _switch(target: KlvState, message: Dictionary) -> void:
	var previous := current_name()
	if current != null:
		current.exit()
		history.append(previous)
		while history.size() > history_size:
			history.remove_at(0)
	current = target
	time_in_state = 0.0
	target.enter(message)
	state_changed.emit(previous, current_name())


func _first_state() -> KlvState:
	for child in get_children():
		if child is KlvState:
			return child
	return null


func _adopt(child: Node) -> void:
	var state := child as KlvState
	if state != null:
		state.machine = self
		state.actor = actor
