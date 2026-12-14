# Individual Component

Link to repo: https://github.com/LolTape/IMT3603-Game-Project

Link to gameprog.md: https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/docs/gameprog.md

Link to individual component andrecme.md (this document): https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/docs/andrecme.md

## Rubric

| Part | Percent | link |
|----|----|----|
|Gameplay video (group) | 5 | [Gameprog.md Gameplay Video](gameprog.md#gameplay-video) |
|Development process (group) | 20 | [Gameprog.md](gameprog.md) |
|Good Code  (individual) | 20 | [andrecme.md Good Code](#good-code) |
|Bad Code  (individual) | 20 | [andrecme.md Bad Code](#bad-code) |
|Reflection (individual) | 20 | [andrecme.md Reflection](#reflection) |
|Code video (individual) | 15 | [andrecme.md Code Video](#code-video) |

## Good Code

### Power-up System - Claim: Most, basically All
The full finished power-up system system is explained in the [code video](#code-video).

#### Resources
For the power-up system I used resources. You can see the [skeleton])https://github.com/LolTape/IMT3603-Game-Project/commit/cce681a44d9beb8c117585663f306f184c67e7c1) here which contains the powerup_description resource format. The resource holds a Name, Description and a PackedScene. The scene extends the PowerupComponent script, meaning any new Powerup made is a subclass of the PowerupComponent. The PowerupComponent finds the Player, and runs the init_power() function which the subclasses (powerups) define themselves. Here is the commit showing how the powerups use the init_power() function: [Commit](https://github.com/LolTape/IMT3603-Game-Project/commit/2e5145ef1936549f43f358ead771769e630b59be) .

It makes a very easy to use system where a Powerup consists of three things: A resource, a scene and a script.

#### Signals
Some of the powerups use Signals to ensure separation of responsibilities. The [invincibility dash](https://github.com/LolTape/IMT3603-Game-Project/commit/aead1bafe111a775433b470f2f76da384641c6a5) for example, uses the on_dash Signal that Player emits. The player doesn't know anything about the powerup, but the powerup knows when the player dashes and sets the player's state to IFRAMES. Other powerups also use signals.

#### Injected behaviour using Callable
One of the powerups, directional dash, uses the Players `dash_direction: Callable` to inject new behaviour. Seen in this [commit](https://github.com/LolTape/IMT3603-Game-Project/commit/9ffc8b0dffb315aeebc23c24299dc2b14c98da15). In this commit the new code replaces some old code, where the player had to keep track of the powerup with `directional_dash: Node` and also check whether it is active to decide what behaviour is correct: `dash(directional_dash.get_dash_direction() if directional_dash else Vector2(input_h_dir, 0))`.

The newer version using the Callable is better because it makes the Player not need to keep track of the powerup, and doesn't need to check what function to use. It just has a default function set to the Callable, and then the powerup just injects a new function. Separation of Responsibilities. 

### Coyote timing - Claim: All
The coyote timing implementation uses one exported value, one timer variable, and one function which is very simple to understand and use. See [commit](https://github.com/LolTape/IMT3603-Game-Project/commit/fca9c262). It uses delta so it is frame independent meaning that 0.5 seconds is 0.5 seconds no matter what framerate. OBS! there is one bug in the code. The function Jump() uses the `coyote_timer` to check if Player is allowed to jump:	`if coyote_timer > 0.0:`, but the coyote_timer only goes does to zero through physics_process after the set time, meaning the player can double jump inside that small window. Can fix this by resetting `coyote_timer = 0.0` in the Jump() function. 

### Refactor of State component (Good Code) - Claim: Some
See [commit](https://github.com/LolTape/IMT3603-Game-Project/commit/4f6c98336d0268a1fd221e3bae47121e9d49116c) Bad things about it mentioned in [Bad Code](#refactor-of-state-component-(bad-code)).

The old state component couldn't set a duration for the state, and the state could be overwritten. The STUNNED state could for example overwrite the IFRAMES state, making the player not have IFRAMES when it should have. The new version implements duration into it, and makes the state a stack, so that it can have multiple states at once.


## Bad Code

### Refactor of State component (Bad Code) - Claim: Some
See [commit](https://github.com/LolTape/IMT3603-Game-Project/commit/4f6c98336d0268a1fd221e3bae47121e9d49116c) Good things about it mentioned in [Good Code](#refactor-of-state-component-(good-code)).

The new version made in the commit, doesn't fully use the new stack. get_state() for example only checks the last given state, which at the time was on purpose, but what if the player for example is given IFRAMES for 2 seconds, and is then STUNNED for 1 second? During that 1 second the player would not have IFRAMES and take damage it is not supposed to. To fix this, we could change `get_state()` to something like `has_state(state)` which would check if the player has the given state and it has not expired. This would let `can_take_damage()` return the correct bool if the player has IFRAMES but another state on top of it.

The state component also doesn't say when any state has expired. At some point they just do, and if external code wants to know if any state has finished, it has to check itself through the state component. A better solution could be to make the state component send out a signal when a state expires.


### Camera script - Claim: All
See the full script here: [camera_2d.gd](https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/camera_2d.gd)

The code has very confusing function names. `get_move_direction()` returns a bool, but also sets the new `move_direction`. `release_camera_on_movement_or_release()` is confusing and doesn't properly tell the reader that it resets the position of the camera.

`move_camera_to_destination` uses `get_process_delta_time()` instead of passing delta as a parameter. This makes it less clear what the function depends on. And also if i want to use it in physics_process instead of process i would have to manually change it to `get_physics_process_delta_time()`. 

In `standing_still()` I use an exact float for a bool check which is a nono: `player.velocity == Vector2(0, 0)`. Should instead use the built in function `is_zero_approx()` to make it safer.

### Lifesteal powerup - Claim: All
See [commit](https://github.com/LolTape/IMT3603-Game-Project/commit/34532cde0ab8f87e9399d6232f45e0b1a4ca19bd).

The code uses a magic number (2.5). Should've instead made a variable like "heal_amount". 

The code directly goes into the health component: 
```gdcscript
		health.current_health += 2.5
		health.health_changed.emit(health.current_health)
```
This is because the health component doesn't have any `heal(amount)` functionality but this is something I should've added both for separation of responsibilities but also so that any future code can use it too. 

I have used two signals and a `has_healed` variable to ensure it only heals once per hit, but there probably is a better way to implement this.



## Reflection


What I learned:

I learned the most through making the powerup system. While making it I looked into Godot specifics like Resource files (tip from friend with experience), Packed Scenes, Signals, autoloads (Teacher assistant), and how nodes and scenes interact with eachother. What took me the longest to understand of all was how nodes and scenes interact and work together. While making the system i learned how to keep systems independent. Using signals and injecting a callable are very easy to understand ways to reduce coupling and works great in a group project where everyone is focusing on their own thing. 

Things I would do differently:

When i was looking back at the camera_2d.gd commits, it was very annoying to go through the history. I was working out how the camera should be designed while commiting, so there are a lot of refactors/fixes and a revert. In the future i will plan more before committing changes i will change/remove later on anyway.

Early on, I made some code together with Lucas, a member of the group. This was great to get in some early functionality like movement, but as we had no "code together" program, Lucas was the one actually coding. We sat beside each other and talked about the code and reviewed and found bugs together, but the actually hands on experience Lucas got through it, I didn't get. So after this, when I started coding on my own, I was further behind on understanding how Godot and how our project looked than the others. If I could redo this i would try to have something of my own to focus on, and also work together with someone else. This would let me get more hands on experience with Godot and give me a better understanding early on. But i wouldn't not work together with someone, as coding together with someone else is very effective in the way that others see holes in your code much faster than you do. I could easily say "x isn't going to work because of y" to Lucas and vice versa. 






## Code Video

The video is about the power-up system.

In the video i mention that some code is generated by AI, this is only the *powerup_choice_menu.gd* and powerup_pickup.gd*. Anything else, like the PowerupComponent, powerups, powerup resources, etc. is made by me.

https://www.youtube.com/watch?v=AWUP3TnJCmY
