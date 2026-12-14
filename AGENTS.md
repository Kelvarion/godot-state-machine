# AGENTS.md: Kelvarion State Machine (free Lite of the Dialogue, Quest & State Machine Kit) for Godot 4

For coding assistants. The API below is taken from the kit's own source files in `addons/kelvarion_quest/`. If this file and the source disagree, the source is right.

Tested on: Godot 4.3, 4.7.2 and 4.8 (standard build, Windows). Not tested: .NET, web, mobile, Godot 3.
Plain typed GDScript: no plugin to enable, no autoloads, no dependencies. Every class name starts with `Klv`. Copy the `addons/kelvarion_quest/` folder into your project.
The walkthrough with runnable examples is `README.txt` in this folder: read the section for the class you are using before you write code.

## Rules that cause most mistakes
- States extend `KlvState` and are children of a `KlvStateMachine` node; the first child is the initial state unless you set `initial_state`. Change state with `transition_to(&"Name", message)` (returns bool).
- In a state, `actor` is the node being driven (the machine's parent unless you set `actor`). Override `enter`, `exit`, `update`, `physics_update`, `handle_input`, `can_enter`, `can_exit`.
- The state machine is flat: no nested or parallel states.
- The Lite has only `KlvState` and `KlvStateMachine`. Dialogue (`KlvDialogue`, `KlvDialogueRunner`, `KlvDialogueBox`) and quests (`KlvQuestTracker`) are in the full kit: do not write code that uses them in a project that has the Lite alone.

## Godot 3 idioms: do not use them
This is Godot 4 GDScript 2.0. Write the Godot 4 form:
- `@export var x: float = 1.0`, not `export var x = 1.0`; `@onready var n = $Child`, not `onready var`.
- `signal.connect(callable)` and `signal.emit(args)`, not `connect("signal", self, "method")` or `emit_signal(...)`.
- `await get_tree().process_frame`, not `yield(...)`. `PackedScene.instantiate()`, not `instance()`.
- `StringName` literals such as `&"coin"`. `Callable`, not `FuncRef`. `FileAccess.open(...)`, not `File.new()`.
- `class_name` classes are global: use `KlvSomething.new()` directly instead of `preload`-ing the script. If the editor reports an unknown `Klv` class, let it finish importing or reopen the project once.

## Run it
The Lite has no test suite. Open `project.godot` and press F5 for the demo, or run headless: `godot --headless --path . --import` once, then your own scene.

## API (from the source)

### KlvState  (extends Node, `kelvarion_quest/state_machine/state.gd`)
One state of a KlvStateMachine. Add it as a child of the machine and override the methods you need. The node's name is the state's name.

Public variables:
```gdscript
## One state of a KlvStateMachine. Add it as a child of the machine and override the methods you need. The node's name is the state's name.
var machine: KlvStateMachine
## The node this machine drives (the machine's [member KlvStateMachine.actor]).
var actor: Node
```
Methods (`_init` is the constructor):
```gdscript
func enter(_message: Dictionary) -> void
func exit() -> void
## Return false to refuse leaving, for example in the middle of an attack.
func can_exit(_next: StringName) -> bool
## Return false to refuse entering, for example while on cooldown.
func can_enter(_previous: StringName) -> bool
func update(_delta: float) -> void
func physics_update(_delta: float) -> void
func handle_input(_event: InputEvent) -> void
func transition_to(next: StringName, message: Dictionary = {}) -> bool
```

### KlvStateMachine  (extends Node, `kelvarion_quest/state_machine/state_machine.gd`)
A finite state machine whose states are child nodes (KlvState). Transitions asked for during enter(), exit() or state_changed run right after the current one finishes, so states can chain safely.
```gdscript
StateMachine (KlvStateMachine)
Idle (a script that extends KlvState)
Walk
```

Signals:
```gdscript
## A finite state machine whose states are child nodes (KlvState).  StateMachine (KlvStateMachine) Idle (a script that extends KlvState) Walk  Transitions asked for during enter(), exit() or state_changed run right after the current one finishes, so states can chain safely.
signal state_changed(previous: StringName, next: StringName)
```
Constants:
```gdscript
const MAX_CHAIN := 32
```
Exported properties:
```gdscript
## Empty means the first KlvState child.
@export var initial_state: KlvState
## The node the states act on. Empty means this node's parent.
@export var actor: Node
@export var history_size: int = 16
```
Public variables:
```gdscript
var current: KlvState
var history: Array[StringName] = []
var time_in_state: float = 0.0
```
Methods (`_init` is the constructor):
```gdscript
func current_name() -> StringName
func get_state(state_name: StringName) -> KlvState
## False if there is no such state or a state refused. Asking for the current state re-enters it.
func transition_to(next: StringName, message: Dictionary = {}) -> bool
## Goes back to the state before this one.
func revert(message: Dictionary = {}) -> bool
```

License: see LICENSE.txt in this folder.
