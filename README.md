# State Machine for Godot 4

A node-based finite state machine in pure GDScript: one node and one script per state, with guards,
history and revert, plus a small playable demo.

![The state machine demo scene](preview.png)

[Free download and full kit on itch.io](https://kelvarion.itch.io/godot-state-machine) | [Tutorial for the full kit](https://kelvarionworks.com/assets/docs/dialogue-quest/tutorial/?utm_source=github)
The picture is the free demo in this repository.

If this saved you an hour, a quick star rating or 1-line comment on our itch.io page helps a tiny indie studio show up in search.
[Rate or comment on itch.io](https://kelvarion.itch.io/godot-state-machine)

Tested on Godot 4.3, 4.7.2 and 4.8 (standard build, Windows). Web, mobile and C# projects have not been tested.

## Try it

Open `project.godot` and press F5. Move with WASD or the arrow keys, dash with Shift or Space.

## Add it to your game

Copy `addons/kelvarion_quest/` into your project.

```
Player
    StateMachine      (KlvStateMachine)
        Idle          (a script that extends KlvState)
        Walk
```

Override `enter(message)`, `exit()`, `update(delta)`, `physics_update(delta)`, `handle_input(event)`,
`can_enter(previous)` or `can_exit(next)` in a state. Change state with:

```gdscript
transition_to(&"Walk", {"speed": 200})
```

## Tests and art

Checked by automated tests.
The demo uses pixel art by Kenney (CC0) and the font Jersey 15 (SIL OFL 1.1), see `demo/art/CREDITS.txt`.

## License

[MIT](LICENSE).

## More

- Tutorial for the full kit: <https://kelvarionworks.com/assets/docs/dialogue-quest/tutorial/>
- Documentation: <https://kelvarionworks.com/assets/docs/dialogue-quest/>
- This sample on itch.io: <https://kelvarion.itch.io/godot-state-machine>
- Dialogue, Quest and State Machine Kit (separate paid kit, not in this repository; the current price is on its itch page): branching dialogue, a quest tracker and the state machine. Buy on itch: <https://kelvarion.itch.io/godot-state-machine>
