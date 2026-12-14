# Biking Valhala
## Table of Contents
- [Student names](#student-names)
- [Repository](#repository)
- [Gameplay video](#gameplay-video)
- [Group discussion development process](#group-discussion-on-development-process)
  - [Development process](#development-process)
  - [Strengths and weaknesses of Godot](#strengths-and-weaknesses-of-godot)
  - [Roles](#roles)
  - [Comunication](#how-you-controlled-process-and-communication-systems-during-development)
  - [File structure](#file-structure)
  - [Version control systems](#use-of-version-control-systems-ticket-tracking-branching-version-control)

## Student names
- Christian Henriksen <chrhenr@stud.ntnu.no>
- Christian Dammen <chrdamm@stud.ntnu.no>
- Andreas Castro Messel <andrecme@stud.ntnu.no>
- Ida Celine Løvås <idaclo@stud.ntnu.no>
- Lucas Jan Kloos <lucasjk@stud.ntnu.no>
- Ife Oyetoyan <ifeoluao@stud.ntnu.no>

## Repository
[Github IMT3603-Game-Project](https://github.com/LolTape/IMT3603-Game-Project)

## Gameplay video
[Youtube link](https://www.youtube.com/watch?v=Q5bP1XEftVU)

## Group discussion on development process

### Development process 

#### GDD
[GDD.md](https://github.com/LolTape/IMT3603-Game-Project/blob/Documentation/GDD.md)

The GDD document proved to be very useful as an initial planning tool which is also how we used it.  In the very first meetings we went over ideas and brainstormed them to fill out the GDD as asked of us. This turned out to be very useful as it gave us a clearer vision of what we wanted to develop, where to start and who wanted to work on what. It taught us the importance of having a planning phase that included a structured vision document to help ferment our ideas into something that could stick. Without it or the ideas being written down structurally and assigning interest I would imagine a lot more chaos where the vision would be a mix of ideas and the development process being less structured as a whole.

**main/dev branch:** One of the things we discussed before development was main/dev branch. We agreed to have a Development branch so that Main could be a stable and "test ready" version of our game. We agreed to only merge into Main through Development, and merge into Development through Pull Requests, which was mostly followed. We didn't set up repo rules, so at some point Main was pushed to instead of Development. This didn't cause any major issues. It did cause a merge conflict between main and development that took maximum one hour of our time to fix. At some point Development was directly pushed into. This didn't cause any issues, but it did make not reviewed and potentially not runnable code get into Development. To avoid this, we could have restricted main to make sure main never is ahead of development. This would stop anyone from merging into main by accident:
- Enable branch protection rules:
  - Require a pull request before merging.
  - Require approvals.
  - Block force pushes.
  - Restrict deletions.
- Restrict to PRs only from Development with GitHub action workflow. 
 
And also restricted development to make sure development is properly reviewed and running. At some point someone has worked directly on Development which could have caused Development to be unstable. To stop that we could have:
- Enable branch protection rules:
  - Require a pull request before merging.
  - Require approvals (optional).
  - Block force pushes.
  - Restrict deletions.


**Commit strategy:** We also discussed commit strategy before development. See [commit strategy](#version-control). This has been great for Pull Requests and understanding code between each other. A few times commits have been made not following the strategy, which can make some commits unclear in what has happened. To stop this we could have enforced the commit conventions:
- Regex check on format of commit messages (e.g. that every message must be formatted like docs/feat/etc(<FILE>): <message>

**Reviewing pull requests:** We agreed that whenever reviewing a pull request, we have to check that it's running and running without errors. This has mostly been done but in a few cases this has been forgotten, leading to errors getting into the Development branch. To stop this we could have used a CI/CD:
##### CI/CD
Automated checks to maintain code and commit quality and consistency.
- Auto testing
- Auto formatting of script files


**Branching:** One of the things we actually didn't discuss before starting was branching. See [Branch strategy](#branch-strategy). We have been doing branching differently, this didn't lead to any impactful issues in any way, only inconsistencies. Though before starting we could have discussed it to put everyone on the same page and make it consistent between everyone. Some things we should have discussed:
- Branch creating (From backlog Issue or general theme like "wolf-enemy")
- One or multiple issues per branch
- Make Development default branch so that any branches made have Development as the default instead of Main


### Strengths and weaknesses of Godot
#### pros:
- **Beginner friendly**
Godot is an engine that was relatively easy to learn, especially for those that had programmed in Python before. Its interface is simple and intuitive, making it easy to navigate and understand. We found that it was straightforward to get something up and running on the screen without having to spend too much time setting things up. This allowed us to focus more on developing the game itself rather than learning the engine.
- **Good amount of tutorials**
Godot has a large collection of tutorials and learning resources available online. There are many guides, videos and community-made examples covering everything from basic movement and player controls to more advanced game mechanics. This makes it easier to find help when encountering problems or learning unfamiliar features. The availability of these resources made learning the engine a much smaller challenge.
- **Light Weight**
Godot is relatively lightweight compared to larger game engines such as Unity and Unreal Engine. It does not require as many system resources to run, and the installation size is relatively small. This means it can run smoothly on less powerful computers and generally takes less time to launch and work with. Its lightweight nature also makes it convenient to download, install and start developing without needing extensive setup or powerful hardware.
-**Very «Gitable»**
Godot worked very well with Git and GitHub for us. It was easy to set up version control and keep track of changes throughout development. Godot's project structure consists mostly of files that can be easily tracked and managed using Git. This made it convenient for multiple people to work on the same project, share changes and collaborate without too much difficulty. It also made it easier to revert unwanted changes and keep backups of previous versions of the project.
- **Opensource**
One of Godot's biggest advantages is that it is completely open source. Its source code is publicly available, meaning that anyone can inspect, modify or contribute to the engine itself. This provides greater transparency and makes it possible to understand how the engine works behind the scenes. It also means that we are not dependent on a single company for updates, licensing or continued support, giving us more freedom and flexibility when working on our projects.
- **Signals**
Using signals can let different components easily work together while limiting coupling. This works great in a project with multiple developers, as all they need to look at when interacting with another component is the signal, instead of for example having to use a direct function call from that component.
#### cons:
- **Multiple ways to do one thing**
We found that Godot often provides multiple ways to achieve the same result. Many tasks can be handled either through the built-in UI using nodes, signals and the Inspector, or directly through code using GDScript. While this flexibility can be useful, it sometimes made development confusing, especially when working as a team. Since we had not agreed on a consistent approach beforehand, different team members sometimes implemented similar functionality in different ways. This made it harder to understand how certain parts of the project worked, follow the flow of the code and maintain consistency across the project.

### Roles
In this course we are introduced to the Six-Animal Model for better working together as a team. A team is best built by one of each animal in the team. Our team was originaly composed of several duplicates of roles. Like we had 2 bears, 2 wolfs and 2 owls we solved this by assigning roles based on the secondary animial if possible and what roles people was willing to take.

- **Bear (leader):** holds the vision for the project and starts the conversation when nobody else does
- **Wolf (manager):** keeps the group balanced, makes sure everyone gets to contribute
- **Owl (Processor):** keeps the group on track by taking notes, watching the schedule and making lists
- **Cat (Cynic):** finds the flaws and possible roadblocks in an idea early, so they can be fixed
- **Rabbit (Facilitator):** notices what is missing, volunteers to get it, and makes sure the group has what it needs to work
- **Puppy (Enthusiast):** supports and builds on ideas, and helps find solutions to problems the cat points out

#### **Given roles**
- lucasjk - Bear
- idaclo - Cat
- chrhenr - Wolf
- chridamm - Rabbit
- andrecme - Puppy
- ifeoluao - Owl

During the project itself we did go a bit away from the different roles we was given, but also kept some aspect of them. The Wolf and Bear did  lot of the leading of the group and starting the meetings as needed and contacting the group. We also shared a lot of the minor taskes like who wrote the meeting summaries or who helped finding bugs and issues.

The Cat, Rabbit, Puppy and Owl roles faded away quickly, and everyone ended up taking part in the tasks that were originally tied to those roles. The main reason is probably that we were new to the model, and it was hard to remember to follow our roles consistently throughout the semester. In addition, most other courses do not use this model. Responsibility is usually divided equally, so any member can contribute to any part of the work, and we naturally fell back into that way of working. 

Looking back, we did not experience all the benefits of the model, but the parts we did use were useful. The Bear and Wolf roles in particular were important for getting the project to where it is now. The biggest challenge was that many of the roles did not come naturally to the people assigned to them, partly because several of us were given our secondary animal. As a result, those roles faded over time. In a future project, we could make it a habit to briefly go through each role at the start of every meeting, so everyone is reminded of their responsibilities.

### How you controlled process and communication systems during development
Our main communication system was through the discord platform. We made a private server where we had different messaging channels dedicated to different themes. ![Picture of our discord server with the meeting messaging chat selected](discord_server.png). This worked very well as we were all accustomed to how discord worked and we could easily give everyone permissions to make channels as needed. We would also be notified as we had the application on when using our computers and some on phone.

For controlling processes we used Scrum boad for our visual project management tool and had planned sprints set to be 1 week. We used the gdd to figure out who wanted to work on what and getting the idea of what we wanted to do for our game. After that we made our first issues and assigned them accordingly, since then we have brought up what we managed to get done during each sprint in our meetings, and brought up new issues we want to prioritize and then assigned them depending on who wants to take them. During a sprint when an issue is designed, we have on them made more issues individually, self assigned them and finished them as we saw fit. ![Picture of our issue board used as a scrum board taken  the 06.11.2026](issue_board.png)

We had meetings every monday at 14:00 where we discussed our progress on the tasks we were assigned. Discord was used from the start of the semester till around the middle of the semester. After we switched partially over to teams where we only had out meetings due to a member not being able to use discord. The rest of the communication still happened over at discord and was relayed over to people who couldn't reach the platform through sms. This caused a lot of annoyance with teams and we noticed a lot of problems with doing it this way.

 Previously during our meetings when we shared progress we also shared our screens to show what we have accomplished. Discord let us do it in 30 fps+ and and downgrade to show clearer text if needed. Teams however was 1-3 fps which made it very hard to show the work that we had done such as animation and gameplay features live. We also noticed teams had worse noise supression which made or team more prone to mute, and only unmute to talk. This made it a more consious decision to talk, instead of letting the discussions flow more naturally. Teams was also slower to load and some team members used linux, which u couldn't install teams on which made the meetings usually starting more late than if on discord. Our choice to keep using discord for other communication came from our experience with teams chatting being nonintuitive, with each channel on teams having it's own file location making it messy to find files, that we found teams notifications more intrusive and that the majority still used discord more actively. It proved it more worth to relay the information being shared on discord, rather than moving platform completely as it was more effecient for us than dealing with the problems teams came with. Towards the end of the semester we all got access to discord again.

### File structure
For the file structure our actual Godot project lives in the ```project/``` folder. Our ```README.md``` and ```GDD.md``` are in the root of the IMT3603-Game-Project folder. 

We have grouped files by what they actually do in the game, so everything for one specific feature is kept close together. We have done this to improve the readability and the making it easier to find what you are looking for. Working under a specific folder for one feature makes it easier to find what you need and minimizing your work affecting unrealted files.

This seperation of files makes it easier to add new content by following the same pattern. Meaning adding a new level goes in the level folder where you can also see how the other levels are done. A file stucture like this makes it easier to work as a team as well. It gives clearity on where files should be and might reduce complicated merge conflicts.

#### Folders
| Folder | Purpose |
|---|---|
| `assets/` | Art, audio and fonts: backgrounds, sprites, tilesets, sounds and fonts. |
| `components/` | Reusable building blocks attached to entities, such as health, hitboxes/hurtboxes, state and power-up handling. |
| `docs/` | Documentation, the gameprog.md and username.md files. |
| `entities/` | The player character and the enemies. |
| `hazards/` | Things that damage the player, such as spikes. |
| `levels/` | The game's levels, plus a shared `level.gd` script. `tutorial/` contains hint zones that show tips to the player. |
| `powers/` | The power-up system. |
| `scenes/` / `scripts/` | Collectibles such as coins, and the coin counter. |
| `ui/` | Menus and on-screen interface: title screen, HUD, pause menu, settings and game over screen. |

#### Shortend version of the file structure
```
IMT3603-Game-Project/
├── project/
│   ├── .godot/
│   ├── assets/
│   ├── components/
│   ├── entities/
│   ├── hazards/
│   ├── levels/
│   ├── powers/
│   ├── scenes/
│   ├── scripts/
│   ├── ui/
│   │   
│   ├── .editorconfig
│   ├── .gitattributes
│   ├── .gitignore
│   ├── basicPlatform.tscn
│   ├── camera_2d.gd
│   ├── export_presets.cfg
│   ├── game_over.tscn
│   ├── game.tscn
│   ├── main.gd
│   ├── project.godot
│   ├── Signals.gd
│   └── sprite_2d.gd
├── .gitattributes
├── .gitignore
├── GDD.md
└── README.md
```

### Use of version control systems (ticket tracking, branching, version control)

#### Ticket tracking
We've used Github's own "Projects" to make an Issue Board. The Issue Board contains five sections: Backlog (issues that we want to complete in our game), Ready to worked on, In progress, In review, Done.

#### Branch strategy
Our main is a stable version that we sometimes push development into. Development branch is where we have actively merged our work into when finished. Branching from development we've done two different ways. First way was making branches from issues and closed the issue-branch after merging into development / finishing the issue. The second way was creating a branch and name it after a theme, for example "enemy-wolf", and then whenever an issue has been completed through that branch, we've written "closes issue #x" in commit messages. For the merge to be accepted someone else has to review the pull request by viewing the new code and also running it on their own machine to ensure it works.

#### Version control
Semantic commits: We've used semantic commits following the format: `<type>(<scope>): <subject>` where `<scope>` is optional.

Example
```
feat: add hat wobble
^--^  ^------------^
|     |
|     +-> Summary in present tense.
|
+-------> Type: chore, docs, feat, fix, refactor, style, or test.
```

This has made it easy to understand between members what others have made/done with their code. This has been especially helpful when reviewing Pull Requests.

#### Group discipline and work ethic

Throughout the project, maintaining a good work ethic and discipline was important for keeping development moving forward. Having weekly meetings and one-week sprints helped us stay organized, maintain a steady development pace and keep track of our progress. Dividing tasks and assigning issues also helped ensure that everyone had responsibilities and something to work towards. The issue board made it easier to see what needed to be done, what was currently being worked on and what had been completed.

We also learned the importance of regular communication and following through on the tasks we had agreed to complete. Weekly meetings gave us an opportunity to discuss progress, address problems and make sure everyone was on the same page. When meetings were missed, it became harder to keep everyone updated and make decisions together, which could slow down development. Although everyone had different schedules and other courses to focus on, it was important to make time for the project and keep contributing throughout the semester. There were also times when tasks took longer than expected or development did not go exactly as planned, requiring us to adjust our priorities and expectations.

Overall, the project showed us that good group work requires more than just dividing tasks between members. It also requires accountability, consistency and discipline from everyone involved. Making steady progress and taking responsibility for assigned work helped us work towards our common goal and complete the project.
