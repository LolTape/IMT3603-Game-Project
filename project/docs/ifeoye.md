# Individual Report Component
by Ife Oyetoyan <ifeoluao@stud.ntnu.no>

## Code Video
My video covers the level-switching system — `main.gd` and `level.gd`, and how they hand the player off between levels. I picked this one because reading the scripts on their own doesn't really tell you much. The interesting part is what happens at runtime: the old level getting freed, the new one spawning in, the player getting teleported to the right spot, the exit signal re-connecting itself for whatever level comes next. You kind of have to watch it happen to get it.

[Youtube link - to be added]

## Good and Bad Code

### Good: Level-switching architecture — [`main.gd` and `level.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/2854590bd218ac0c75558cd2bbfbb6cb29f43a8b)
Before this, we had no real way of moving between levels, so every level would've needed to know what came after it, hard-coded in. I split it into two pieces instead. `level.gd` sits on every level's root node and only cares about one thing: its own `Exit` area. When the player walks into it, it fires a `level_completed` signal and that's it, job done. `main.gd` is the one that actually owns the list of levels and the order they go in, and it's the only script that reacts to that signal — freeing the old level, spawning the next one, moving the player to its `PlayerSpawn` marker. Neither script has to know how the other one works internally, they just agree on a signal name and two node names. Anyone could drop in a brand new level scene without touching `main.gd`.

The bit I like most is actually this one line, which only exists because I ran into a bug while testing:
```gdscript
func _on_level_completed() -> void:
	# Deferred: this is usually triggered from a physics callback (body_entered),
	# and swapping levels mid-physics-query causes errors.
	load_level.call_deferred(current_index + 1)
```
`body_entered` gets called from inside Godot's physics step, and if you try to free/instantiate nodes while a physics query is still running, it throws errors. Took me a bit to figure out why. `call_deferred` just pushes the actual level swap to the end of the frame so physics is done doing its thing first. Not a big line of code, but it's the kind of Godot-specific trap you only really learn by hitting it.

### Good: Spike hazard — [`spikes.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/9963c7915dd45ef4b73490f2d8d7c31dcc234e2a)
This one I liked because it barely had to add anything new. Almost everything the spikes needed — detecting the player, dealing damage, knockback — already existed in `HitboxComponent`/`HurtboxComponent`. The only genuinely new behaviour was damaging the player repeatedly while they stand in the spikes, which just needed a cooldown:
```gdscript
func _physics_process(delta: float) -> void:
	_cooldown -= delta
	if _cooldown > 0.0:
		return
	for area in hitbox.get_overlapping_areas():
		if area is HurtboxComponent:
			area.take_hit(damage, hitbox)
			_cooldown = tick_time
			return
```
The `tick_time` number (how often you take damage while standing in them) started as a guess — `0.5` — and I bumped it to `1.0` after actually playtesting it ([`9d39e71`](https://github.com/LolTape/IMT3603-Game-Project/commit/9d39e71e5306ad28dcfccc7e18e80ad3bb8d767a)), because 0.5 felt brutal in practice. Good reminder that "good code" here isn't only about structure, half of it is numbers you can't really get right until you've played the thing.

### Bad: a real bug in my first `StateComponent` — [`bb86620`](https://github.com/LolTape/IMT3603-Game-Project/commit/bb86620b1254c85f35c2145ba27f6ed28bf13b1a), fixed two commits later in [`de0e9aa`](https://github.com/LolTape/IMT3603-Game-Project/commit/de0e9aaa19c5407849ad75948ca7af151b685cbf)
My first version of `StateComponent` (which Lucas and Andreas later turned into the stack-based version that's in the game now) had a bug that's a little embarrassing in hindsight:
```gdscript
func change_state(new_state):
	current_state = State.new_state
```
This doesn't do what it looks like it does. `State.new_state` is trying to grab a constant literally called `new_state` off the `State` enum — which doesn't exist — instead of using the parameter's value. I meant to write `current_state = new_state`. I did label the commit "(Unfinished)" so I knew it wasn't hooked up to anything yet, but honestly I just hadn't run the one function the whole file existed for. I caught it myself later and rewrote it properly with early returns for the dead/no-op states, but it's a decent example of GDScript being dynamically typed — this kind of typo doesn't blow up until something actually calls it at runtime.

### Bad: a no-op tween and some leftover prints — [`hud.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/b98119880846b24d3b8504c8acf2c0e8a40f2246) and [`916f301`](https://github.com/LolTape/IMT3603-Game-Project/commit/916f3011474a685a6c3c2b565af4501698b1448c)
```gdscript
func _on_health_changed(new_amount: float) -> void:
	health_bar.value = new_amount
	create_tween()
```
I called this commit "(not finished)" and it really wasn't — `create_tween()` here creates a tween and then just... drops it. Nothing's attached to it, so the line does nothing at all. I did eventually go back and build the actual animation properly (killing any tween already running, easing it in), but there was a commit sitting in between where this line was pure dead weight.

Same stretch of work, I left `print()` statements in both `hud.gd` and `level.gd`:
```gdscript
func _on_exit_body_entered(body: Node2D) -> void:
	print("Exit touched by: ", body.name, " | in player group: ", body.is_in_group("player"))
```
Useful while I was figuring out if the signals were even firing, not useful once I knew they were — and I never went back and deleted them. They're still sitting in the codebase right now, printing on every single run. Small thing, but it's exactly the kind of cleanup that gets skipped when you're focused on the next feature instead of the one you just finished.

## Personal Reflection
If I'm honest about my own commits, there's a pretty obvious pattern: my first attempt at something was almost always a bit broken, and the version I'd actually show someone only showed up after I played the game and noticed something was off. The `StateComponent` bug, the half-built tween, the spike damage number that felt too punishing — none of those got fixed because I reread the code and spotted a flaw, they got fixed because I ran the game and it felt wrong or broke. That's probably the main thing I'm taking out of this course, more than any specific Godot feature: you can't just reason your way to "this is good" sitting at the editor, you have to actually play it.

I also got a much better feel for how Godot wants you to use signals and the node tree than I had at the start. Making `level.gd` and `main.gd` only talk to each other through a signal and two agreed node names, instead of `main.gd` just reaching in and grabbing whatever it wanted, made the whole "decoupling" idea click in a way lectures hadn't quite managed. I saw the payoff directly too — when Lucas and Andreas rebuilt `StateComponent` into the duration/stack version later on, nothing that called `can_attack()` or `can_take_damage()` had to change, because none of us had ever depended on how the state was stored internally, just on those functions.

The bad examples are a bit more uncomfortable to look at, because none of them were really about not understanding Godot — they were about not checking my own work. The `State.new_state` typo, the dead `create_tween()` call, the prints I never cleaned up — I could've caught every one of these just by re-reading the diff before committing it, or actually running the one function I'd just written. Calling a commit "(unfinished)" was honest, but it also gave me an easy excuse to stop looking at it. Something I'd actually want to do differently next time is treat "unfinished" as something to go fix that same sitting, not a note I leave for future me.