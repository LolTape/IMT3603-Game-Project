# Individual Submission

**Christian Dammen**
[Repository](https://github.com/LolTape/IMT3603-Game-Project.git)

## Rubric

| Description | Weight |
|---|---:|
| Gameplay video (group) | 15 |
| Development process (group) | 30 |
| Good Code (individual) | 10 |
| Bad Code (individual) | 15 |
| Reflection (individual) | 30 |
| Code video (individual) | 0 |
| **Total** | **100** |

Code video is weighted at 0 and is therefore not included in the submission.

## Good Code

### Level 3 (`level_3.tscn`)

[View `level_3.tscn`](https://github.com/LolTape/IMT3603-Game-Project/blob/main/project/levels/level_3.tscn).

Level 3 was designed around platforming challenges that require the player to perform precise jumps while avoiding various hazards, including spikes and moving enemies such as birds. The level focuses on timing, movement and positioning, encouraging players to pay attention to their surroundings and adapt to obstacles as they progress.

I consider this a good example of my contribution because the level combines different gameplay elements to create a challenging and engaging experience. The placement of platforms, enemies and hazards encourages players to think carefully about when and where to jump rather than simply moving forward. By combining these elements, the level creates a more varied gameplay experience and tests the player's ability to react to different situations.

Another important aspect of the level design was balancing the difficulty. The challenges needed to be demanding enough to keep the player engaged without making the level unnecessarily frustrating. This required considering how the different obstacles interact with each other and how the player would approach each section of the level.

Overall, I believe Level 3 demonstrates a good application of level design principles by combining platforming mechanics, environmental hazards and enemy placement to create a challenging but enjoyable level.

## Bad Code

### Attack hitboxes did not switch sides (part of `player.gd`)

The problematic [original implementation in `player.gd`](https://github.com/LolTape/IMT3603-Game-Project/commit/6a37f9fef378810203b5a60e6eae8fa6fca50bd9) was later fixed in [PR #120](https://github.com/LolTape/IMT3603-Game-Project/pull/120/changes/cdf167a974ccc6fa654e92147ac3d219ff140426).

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

Throughout this course, I learned a lot about Godot, GDScript, level design, and game development in general. Before starting this project, I had limited experience developing a game of this scale. Working on the project gave me the opportunity to gain practical experience and develop a better understanding of how the different parts of a game work together.

One of the areas I learned the most about was level design. Creating Level 3 gave me experience with designing platforming challenges and understanding how the placement of platforms, enemies and environmental hazards affects the player's experience. I learned that level design is not simply about placing objects in a scene. It also involves considering the difficulty curve, the flow of the level and how players are expected to interact with their surroundings. A level should provide enough challenge to keep players engaged without making progression feel unfair or frustrating. This is something I became more aware of throughout the development process.

I also gained a better understanding of how gameplay mechanics are implemented using GDScript. Working with the player and other gameplay systems helped me understand how different components interact with each other. In particular, the issue with the attack hitboxes taught me an important lesson about debugging and testing. The original implementation worked when the player was facing one direction, but failed when the player turned around. Fixing this issue helped me understand the importance of considering different situations when implementing a mechanic. I learned that it is not enough for code to work in one specific scenario, it should behave correctly across the different situations a player might encounter.

Another important thing I learned was that game development involves more than just writing code or creating levels. Different gameplay elements need to work together to create a consistent experience. Level design, programming and gameplay mechanics are closely connected, and a change in one area can affect other parts of the game. This made me appreciate the importance of testing and considering the overall player experience throughout development.

Working on a group project also gave me more experience with collaborative development than I had before. It taught me the importance of using GitHub properly to track changes, manage different versions and keep everyone's contributions organized. I also learned how important communication is when multiple people are working on the same project, especially when making changes to shared parts of the codebase. Using branches and pull requests helped me understand how to integrate changes safely while avoiding conflicts with other people's work. Overall, I learned that successful group development requires not only dividing tasks but also good communication and coordination.

If I were to approach a similar project again, I would put more emphasis on testing features throughout development rather than only checking whether they work under normal conditions. I would also try to plan and evaluate level difficulty more systematically to make sure that the gameplay progression feels natural. These are areas where I believe I could improve based on what I experienced during this project.

Overall, this course gave me a much better understanding of the game development process. I improved my skills in Godot and GDScript, gained practical experience with level design and learned how to identify and fix problems in gameplay mechanics. Most importantly, I learned how programming, design and testing work together to create a complete game. The experience has made me more confident in approaching game development projects and has given me a stronger foundation to build on in the future.