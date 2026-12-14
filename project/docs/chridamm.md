# Individual Submission

**Christian Dammen**
[Repository](https://github.com/LolTape/IMT3603-Game-Project.git)

## Rubric

| Description | Weight |
|---|---:|
| Gameplay video (group) | 15 |
| Development process (group) | 30 |
| Good Code (individual) | 15 |
| Bad Code (individual) | 15 |
| Reflection (individual) | 25 |
| Code video (individual) | 0 |
| **Total** | **100** |

Code video is weighted at 0 and is therefore not included in the submission.

## Good Code

### Level 3

[View `level_3.tscn`](https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/levels/level_3.tscn).

My contribution to this code: All

Level 3 was designed around platforming challenges that require the player to perform precise jumps while avoiding various hazards, including spikes and moving enemies such as birds. The level focuses on timing, movement and positioning, encouraging players to pay attention to their surroundings and adapt to obstacles as they progress.

I consider this a good example of my contribution because the level combines different gameplay elements to create a challenging and engaging experience. The placement of platforms, enemies and hazards encourages players to think carefully about when and where to jump rather than simply moving forward. By combining these elements, the level creates a more varied gameplay experience and tests the player's ability to react to different situations.

Another important aspect of the level design was balancing the difficulty. The challenges needed to be demanding enough to keep the player engaged without making the level unnecessarily frustrating. This required considering how the different obstacles interact with each other and how the player would approach each section of the level.

Overall, I believe Level 3 demonstrates a good application of level design principles by combining platforming mechanics, environmental hazards and enemy placement to create a challenging but enjoyable level.

### Player attack system
[View `player.gd`](https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/entities/character/player.gd).

My contribution to this code: Most

```gdscript
func attack1() -> void:
	if is_attacking:
		return

	is_attacking = true
	attack_sound1.play()
	hitbox1.monitoring = true

	await get_tree().create_timer(0.2).timeout

	hitbox1.monitoring = false
	is_attacking = false

func attack2() -> void:
	if is_attacking:
		return

	is_attacking = true
	attack_sound2.play()
	hitbox2.monitoring = true

	var direction = 1.0

	if sprite.flip_h:
		direction = -1.0

	velocity.x = direction * lunge_speed

	await get_tree().create_timer(lunge_duration).timeout

	hitbox2.monitoring = false
	is_attacking = false
```

I consider the implementation of the player's two attack functions, attack1() and attack2(), to be a good example of code because they handle the player's attacks in a clear and organized way. Both functions manage the attack state, activate the appropriate hitbox and use timers to control how long the attack remains active.

One aspect I consider particularly good is the use of the is_attacking variable. At the beginning of both functions, the code checks whether the player is already attacking. If this is the case, the function returns immediately. This prevents the player from starting another attack before the current one has finished. By using the same variable for both attacks, the implementation also ensures that the two attacks cannot accidentally overlap.

Another good aspect is the use of await get_tree().create_timer().timeout to control the duration of the attacks. Instead of using additional logic in the main update loop to track how long an attack has been active, the functions can wait for a specified amount of time before continuing. This makes the attack logic easier to follow and keeps the activation and deactivation of the hitboxes together in the same function.

The two attacks also have different behaviours while following a similar structure. The first attack activates hitbox1 for a short period of time, while the second attack activates hitbox2 and additionally makes the player lunge forward. The second attack determines the movement direction based on sprite.flip_h, ensuring that the lunge happens in the direction the player is facing. This allows the same function to work when the player is facing either left or right without needing separate implementations.

Overall, I consider these functions a good example of code because they separate the two attack behaviours while maintaining a consistent structure. They use simple state management, timers and existing player variables to create functional gameplay mechanics without introducing unnecessary complexity. Working with these functions also helped me understand how GDScript can combine asynchronous operations, collision detection and player movement to create interactive gameplay systems.

## Bad Code

### Attack hitboxes did not switch sides

The problematic [original implementation in `player.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/6a37f9fef378810203b5a60e6eae8fa6fca50bd9) was later fixed in [PR #120](https://github.com/LolTape/IMT3603-Game-Project/pull/120/changes/cdf167a974ccc6fa654e92147ac3d219ff140426).

My contribution to this code: Some

Initially, the player's attack hitboxes did not change direction when the player turned around and moved to the left. As a result, attacks would still register on the right side of the player, regardless of which direction the player was facing. This caused the attack mechanics to behave incorrectly and made combat less intuitive.

The issue was fixed by introducing an `update_hitbox_direction()` function, which adjusts the horizontal scale of both hitboxes based on the player's current facing direction.

```gdscript
func update_hitbox_direction() -> void:
    var direction = facingDirection

    hitbox1.scale.x = abs(hitbox1.scale.x) * direction
    hitbox2.scale.x = abs(hitbox2.scale.x) * direction
```

By using the absolute value of each hitbox's original horizontal scale and multiplying it by the player's facing direction, the hitboxes are correctly mirrored when the player turns around. This ensures that attacks consistently register on the side the player is facing.

I consider this an example of bad code because the original implementation did not properly account for changes in the player's facing direction. Although the attack mechanics worked in one direction, they failed to behave as expected when the player turned around.

This issue also highlights the importance of testing gameplay mechanics under different conditions. Testing the attack system while facing both left and right would have helped identify the problem earlier. It demonstrates how seemingly small oversights can affect the overall gameplay experience.

## Reflection

Throughout this course, I learned a lot about Godot, GDScript, level design, and game development in general. Before starting this project I had limited experience developing a game of this scale. Working on the project gave me the opportunity to gain practical experience and develop a better understanding of how the different parts of a game work together.

One of the areas I learned the most about was level design. Creating Level 3 gave me experience with designing platforming challenges and understanding how the placement of platforms, enemies and environmental hazards affects the player's experience. I learned that level design is not simply about placing objects in a scene, but also involves considering the difficulty curve, the flow of the level and how players interact with their surroundings. A level should provide enough challenge to keep players engaged without making progression feel unfair or frustrating.

I also gained a better understanding of how gameplay mechanics are implemented using GDScript. Working with the player and other gameplay systems helped me understand how different components interact. In particular, the issue with the attack hitboxes taught me an important lesson about debugging and testing. The original implementation worked when the player was facing one direction, but failed when the player turned around. Fixing this issue showed me the importance of considering different situations when implementing mechanics, rather than only making sure they work under normal conditions.

Working on a group project also gave me more experience with collaborative development. I learned how important communication is when several people are working on the same project, especially when making changes to shared parts of the code. Although I understood the purpose of using GitHub, I sometimes found it difficult to consistently follow the workflow with branches, issues and pull requests. This made me realize that collaborative development requires more organization and coordination than simply dividing tasks between team members. It also showed me the importance of keeping track of changes and communicating with others to avoid misunderstandings and conflicts.

If I were to approach a similar project again, I would put more emphasis on testing features throughout development rather than only checking whether they work under normal conditions. I would also spend more time planning and organizing my tasks before starting development, so that I have a clearer idea of what needs to be done and can avoid rushing certain features towards the end. Additionally I would be more organized when using GitHub and following a collaborative workflow.

Overall, this course gave me a much better understanding of the game development process. I improved my skills in Godot and GDScript, gained practical experience with level design and learned how to identify and fix problems in gameplay mechanics. The experience has made me more confident in approaching game development projects and has given me a stronger foundation to build on in the future.