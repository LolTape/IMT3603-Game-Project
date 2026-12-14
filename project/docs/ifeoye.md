# Individual Report Component
by Ife Oyetoyan <ifeoluao@stud.ntnu.no>

## Rubric
I have chosen to adjust my weighting so that the individual code video is not required (weight 0). The weights add up to 100.

| Description | Weight |
|---|---|
| Gameplay video (group) | 10 |
| Development process (group) | 20 |
| Good Code (individual) | 20 |
| Bad Code (individual) | 20 |
| Reflection (individual) | 30 |
| Code video (individual) | 0 |
| **Total** | **100** |

## Project contributions and process

### Overview of my code
| Code | Claim | Notes |
|---|---|---|
| [`levels/level.gd`](../levels/level.gd) | All | Others touched it |
| [`main.gd`](../main.gd) (level switching) | Most | Andreas Castro Messel did some, Christian Dammen touched it |
| [`hazards/spikes.gd`](../hazards/spikes.gd) | Touched | Based on Christian Henriksen's spike script; I tuned the damage tick time and fixed it for the levels |
| [`ui/hud.gd`](../ui/hud.gd) | Most | Lucas Jan Kloos did some |
| [`components/state_component.gd`](../components/state_component.gd) | Some | I wrote the original version; Lucas Jan Kloos and Andreas Castro Messel rewrote it into the stack-based version |

### What I worked on, in order
**HUD and health bar (October).** My first real task was the HUD ([`916f301`](https://github.com/LolTape/IMT3603-Game-Project/commit/916f3011474a685a6c3c2b565af4501698b1448c), [`03406a0`](https://github.com/LolTape/IMT3603-Game-Project/commit/03406a0)). I made the HUD scene, connected the health bar to the player's `HealthComponent` through its `health_changed` signal, and later added a tween so the bar animates when you take damage instead of jumping straight to the new value ([`b981198`](https://github.com/LolTape/IMT3603-Game-Project/commit/b98119880846b24d3b8504c8acf2c0e8a40f2246), [`d214421`](https://github.com/LolTape/IMT3603-Game-Project/commit/d214421)). I also updated the HUD layout and styling ([`9e16431`](https://github.com/LolTape/IMT3603-Game-Project/commit/9e16431)) and set up the first game over scene ([`8192b57`](https://github.com/LolTape/IMT3603-Game-Project/commit/8192b57)). This work was on the `ui` branch.

**StateComponent (late October to early November).** On the `50-state-handler` branch I wrote the first version of `StateComponent`, with the states `NORMAL`, `STUNNED`, `DEAD` and later `IFRAMES` ([`bb86620`](https://github.com/LolTape/IMT3603-Game-Project/commit/bb86620b1254c85f35c2145ba27f6ed28bf13b1a), [`de0e9aa`](https://github.com/LolTape/IMT3603-Game-Project/commit/de0e9aaa19c5407849ad75948ca7af151b685cbf)). I connected it to the health and player components ([`8b3fb16`](https://github.com/LolTape/IMT3603-Game-Project/commit/8b3fb16)), which also fixed a bug where the death sound kept repeating, and removed the old invincibility-time method that it replaced ([`a3c974f`](https://github.com/LolTape/IMT3603-Game-Project/commit/a3c974f)). Lucas and Andreas later rebuilt it into the stack-based version with durations that is in the game now.

**Level switching (November).** On the `68-levelswitching` branch I built the system for moving between levels: `level.gd`, `main.gd`, and splitting the game into separate level scenes ([`2854590`](https://github.com/LolTape/IMT3603-Game-Project/commit/2854590bd218ac0c75558cd2bbfbb6cb29f43a8b)). This is the code I discuss under Good Code. I also added the door sprite assets used for level exits ([`cdf8e92`](https://github.com/LolTape/IMT3603-Game-Project/commit/cdf8e92)).

**Level 2, spikes and tutorial hints (December).** Towards the end I worked on level design on the `level2` branch: placing and scaling spikes in level 2 ([`11df1e8`](https://github.com/LolTape/IMT3603-Game-Project/commit/11df1e8)), tuning the spike damage tick time after playtesting ([`9d39e71`](https://github.com/LolTape/IMT3603-Game-Project/commit/9d39e71e5306ad28dcfccc7e18e80ad3bb8d767a)), and adding a powerup pickup, an instructions label and a hint zone to one of the levels ([`82ff16f`](https://github.com/LolTape/IMT3603-Game-Project/commit/82ff16f), [`a52abea`](https://github.com/LolTape/IMT3603-Game-Project/commit/a52abea)).

**Documentation.** I wrote the section of `gameprog.md` about team roles and the Six-Animal Model ([`d240718`](https://github.com/LolTape/IMT3603-Game-Project/commit/d240718)). My assigned role was the Owl (processor).

### How I worked
I usually picked up an issue from our board in the weekly Monday meeting, did the work on a feature branch, and opened a pull request into `development` for someone else to review and run. Looking back at my own commit history, I followed our semantic commit format (`feat(hud): ...`, `fix: ...`) most of the time but not always. Commits like "added tween service", "Fix level spikes gd" and "added lvl2 back" don't say much about what actually changed, and those were usually the ones I made in a hurry. My work also came in bursts around deadlines and meetings rather than evenly across the weeks. That's especially visible in December, when a lot of my level and spike commits landed on the same day. Spreading the work out more would have left time to clean up things like the leftover prints I mention under Bad Code.

## Good Code

### Level-switching architecture (All of `level.gd`, Most of `main.gd`) — [`main.gd` and `level.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/2854590bd218ac0c75558cd2bbfbb6cb29f43a8b)
Before this, we had no real way of moving between levels, so every level would've needed to know what came after it, hard-coded in. I split it into two pieces instead. `level.gd` sits on every level's root node and only cares about one thing: its own `Exit` area. When the player walks into it, it fires a `level_completed` signal and that's it, job done. `main.gd` is the one that actually owns the list of levels and the order they go in, and it's the only script that reacts to that signal — freeing the old level, spawning the next one, moving the player to its `PlayerSpawn` marker. Neither script has to know how the other one works internally, they just agree on a signal name and two node names. Anyone could drop in a brand new level scene without touching `main.gd`.

The bit I like most is actually this one line, which only exists because I ran into a bug while testing:
```gdscript
func _on_level_completed() -> void:
	# Deferred: this is usually triggered from a physics callback (body_entered),
	# and swapping levels mid-physics-query causes errors.
	load_level.call_deferred(current_index + 1)
```
`body_entered` gets called from inside Godot's physics step, and if you try to free/instantiate nodes while a physics query is still running, it throws errors. Took me a bit to figure out why. `call_deferred` just pushes the actual level swap to the end of the frame so physics is done doing its thing first. Not a big line of code, but it's the kind of Godot-specific trap you only really learn by hitting it.

## Bad Code

### A real bug in my first `StateComponent` (Some) — [`bb86620`](https://github.com/LolTape/IMT3603-Game-Project/commit/bb86620b1254c85f35c2145ba27f6ed28bf13b1a), fixed two commits later in [`de0e9aa`](https://github.com/LolTape/IMT3603-Game-Project/commit/de0e9aaa19c5407849ad75948ca7af151b685cbf)
My first version of `StateComponent` (which Lucas and Andreas later turned into the stack-based version that's in the game now) had a bug that's a little embarrassing in hindsight:
```gdscript
func change_state(new_state):
	current_state = State.new_state
```
This doesn't do what it looks like it does. `State.new_state` is trying to grab a constant literally called `new_state` off the `State` enum — which doesn't exist — instead of using the parameter's value. I meant to write `current_state = new_state`. I did label the commit "(Unfinished)" so I knew it wasn't hooked up to anything yet, but honestly I just hadn't run the one function the whole file existed for. I caught it myself later and rewrote it properly with early returns for the dead/no-op states, but it's a decent example of GDScript being dynamically typed — this kind of typo doesn't blow up until something actually calls it at runtime.

### A no-op tween and some leftover prints (Most of `hud.gd`, All of `level.gd`) — [`hud.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/b98119880846b24d3b8504c8acf2c0e8a40f2246) and [`916f301`](https://github.com/LolTape/IMT3603-Game-Project/commit/916f3011474a685a6c3c2b565af4501698b1448c)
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