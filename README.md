# OinkJam2_Finwalkers
Repo for Finwalkers, an entry for Oink Game Jam 2
- Design, programming, music: stinko
- Art: mcbrib, stinko

## Day 1 (4/30)
- Initial planning and prep was done- document will be attached at the bottom of this daily log.
- Basic TestEnvironment was created
- Basic buttons and room scrolling created
- Basic Timer added

## Finwalkers Overview (exported from Obsidian Notes)

Themes:
- Under Pressure (Time-based?)
- Imposter (Deduction?)

## Inspiration
- SM64 Face Game
- That one game where you have to find your friend among NPCs and kill them
- Papers Please (Specifically the Kiosk functionality and seeking for smugglers)

## Game Idea
### Name: Finwalkers
- General Summary: You are an ocean diver whose been tasked with diving deep underwater and finding 'Finwalkers', mysterious entities that mimic and imitate real sea creatures. Each round has a specific time allotted to find the Finwalkers (several in each round). You must avoid harming any real sea creatures, otherwise you lose.

- Engine: Likely Godot
- Art: 2D, Likely Aseprite

#### Gameplay Breakdown:

- Player is a deep-sea diver hired by X company to hunt Finwalkers.
- Different levels, all ranking in increasing difficulty.
	- Each level has at least one environment, such as a coral reef, deep sea cave, sandy plateau, etc., harder levels may have more environments once you finish the initial one (essentially, a new round within the same level).
	- Each environment has at least one 'sector', an area of the environment for you to hunt in. Hard levels/environments will have multiple sectors, meaning the player has to choose which sector to look at in order to actually hunt (this is essentially a method of creating reduced scope- instead of having one big area for the player to look at, break it into multiple chunks, or 'Sectors')
- Each level will have a designated amount of Finwalkers, and a designated time to find the Finwalkers.
- Players will have a 'beastiary' to look at, which serves two purposes:
	- The first being a guide to reference what real sea creatures look like
	- The second being traits that are found commonly in Finwalkers
- Once the player has found all the Finwalkers, they may proceed to the next level
- THIS NEXT PART IS DEBATABLE:
	- A player has a set amount of 'lives' or 'durability' to their suit. The time for each level will relate to the 'durability or oxygen' of the suit.
	- In harder levels, Finwalkers may randomly attack the player, resulting in the loss of life or time


#### Art Breakdown:

##### Some Inspirations:
- Chill Aquarium
- Almost any/every underwater area of Nintendo Games
	- Such as SM64, Kirby, SMG1/2, etc.
- Dredge
- Subnautica
- Dave the Diver

##### General Idea
- Everything will be mostly two parts- sprites and backgrounds
- Sprites will be sea creatures/Finwalkers
- Backgrounds are just the backgrounds for environments. (Parallax might be nice? But not necessary)

#### Audio Breakdown:
- I think something that is nostalgic and reminiscent would do well here- a lot of my 'vibes' inspiration is coming from old retro games because I think they have an almost unsettling vibe to them
- Clean instruments, distinct bubbly almost
- Needs to be loopable or long enough for a single round
- Maybe layerable? So that as time is running out it the music ramps up and gets more intense


#### Game Specific Elements

##### Fish List

| Real Name          | Type           | Am I Normal or Weird? (General description for designing) |
| ------------------ | -------------- | --------------------------------------------------------- |
| Megamouth Shark    | Shark          | Normal                                                    |
| Giant Spider Crab  | Crab           | Weird                                                     |
| Atlantic Wolffish  | Fish           | Weird                                                     |
| Sunfish            | Fish           | Normal                                                    |
| Pacific Hagfish    | Worm           | Weird                                                     |
| Pigbutt Worm       | Worm/Jelly     | Weird                                                     |
| Giant Oarfish      | Fish/Eel       | Weird                                                     |
| Giant Siphonophore | Fish/Eel/Jelly | Weird                                                     |
| Blobfish           | Fish           | Weird                                                     |
| Goblin Shark       | Shark          | Weird                                                     |
| Anglerfish         | Fish           | Weird                                                     |
| Fangtooth          | Fish           | Weird                                                     |
| Giant Isopod       | Fish?          | Weird                                                     |
| Colossal Squid     | Squid          | Weird                                                     |
| Binocular Fish     | Fish           | Weird                                                     |
| Vampire Squid      | Squid          | Weird                                                     |
| Nautilus           | Fish?          | Normal                                                    |
| Crabs              | Crab           | Normal                                                    |
| Bristlemouth       | Fish           | Normal                                                    |
| Herring            | Fish           | Normal                                                    |
| Lanternfish        | Fish           | Normal                                                    |
| Capelin            | Fish           | Normal                                                    |
| Sardine            | Fish           | Normal                                                    |
| Tilapia            | Fish           | Normal                                                    |
| Carp               | Fish           | Normal                                                    |
| Pollock            | Fish           | Normal                                                    |

##### Finwalker Traits


| Trait                               | Difficulty |
| ----------------------------------- | ---------- |
| Human Limbs                         | Easy       |
| Large Eyes                          | Easy       |
| Black Tentacles                     | Easy       |
| Long/Short Body                     | Medium     |
| Not a registered fish               | Medium     |
| 'Glitch' (Happens randomly)         | Hard       |
| Infected (slight green hue, sludge) | Hard       |
| Wrong colors                        | Hard       |

## Day 2 - 5/1

- Added clicking functionality to fish
- Added friendly/hostile fish
- Added a progress bar under timer for oxygen
- Added basic main menu
- Added temporary photos from google for placeholders
- Added slight lerp effect on room transition
- Added error markers, for when player shoots the wrong fish

## Day 3 - 5/2

- Created more refined lists for game assets
##### Finwalker Traits



Sunlight = 0
Twilight = 1
Midnight = 2
Abyss = 3
Trenches = 4

##### Environment List

| Environment | Tileable? (Only Horizontally) | Dimensions (will be scaled up) | Themes                                 | Specific Notes                                                                                           | Light?          | Depth Number |
| ----------- | ----------------------------- | ------------------------------ | -------------------------------------- | -------------------------------------------------------------------------------------------------------- | --------------- | ------------ |
| Sunlight    | Yes                           | 480x270                        | Bright, sunny happy                    | Maybe there is no sand/ground visible? Only water                                                        | Sunlight        | 0            |
| Twilight    | Yes                           | 480x270                        | Gleamy, Sparkling, Dimmed              | Can start experimenting with ground/ocean floor                                                          | Dimmed Sunlight | 1            |
| Midnight    | Yes                           | 480x270                        | Dull, almost boring, not much activity | This layer should have barely any light, this is the last level before the player will have 'flashlight' | Low Light       | 2            |
| Abyss       | Yes                           | 480x270                        | Caves, cliffs, gloomy and dark         |                                                                                                          | None            | 3            |
| Trenches    | Yes                           | 480x270                        | Unsettling. Ocean Floor.               |                                                                                                          | None            | 4            |

##### Fish List

| Fish                  | Dimension   | Top Layer | Bottom Layer |     |
| --------------------- | ----------- | --------- | ------------ | --- |
| Humpback Whale        | x64         | Sunlight  | Sunlight     |     |
| Clownfish             | x32         | Sunlight  | Sunlight     |     |
| Sardine               | x32         | Sunlight  | Twilight     |     |
| Tilapia               | x32         | Sunlight  | Twilight     |     |
| Herring               | x32         | Sunlight  | Twilight     |     |
| Nautilus              | x32         | Sunlight  | Twilight     |     |
| Carp                  | x32/x64     | Sunlight  | Twilight     |     |
| Capelin               | x32         | Sunlight  | Twilight     |     |
| Pollock               | x32         | Sunlight  | Twilight     |     |
| Sea Horse             | x32         | Sunlight  | Twilight     |     |
| Sea Turtle            | x32         | Sunlight  | Twilight     |     |
| Wahoo                 | x32         | Sunlight  | Twilight     |     |
| Great White Shark     | x32/x64     | Sunlight  | Twilight     |     |
| Blue Tang             | x32         | Sunlight  | Twilight     |     |
| Stingray              | x32/x64     | Sunlight  | Twilight     |     |
| Surgeon Fish          | x32         | Sunlight  | Twilight     |     |
| Lobster               | x32         | Sunlight  | Midnight     |     |
| Crab                  | x32         | Sunlight  | Midnight     |     |
| Lantern Fish          | x32         | Twilight  | Midnight     |     |
| Vampire Squid         | x32         | Twilight  | Midnight     |     |
| Gigantocypris         | x32         | Twilight  | Midnight     |     |
| Swordfish             | x64         | Twilight  | Midnight     |     |
| Wolf Eel              | x64         | Twilight  | Midnight     |     |
| Catshark              | x64         | Twilight  | Midnight     |     |
| Hogfish               | x32         | Twilight  | Midnight     |     |
| Tomopteris Worm       | x32         | Twilight  | Abyss        |     |
| Bristlemouth          | x32         | Twilight  | Abyss        |     |
| Octopus               | x32/x64     | Twilight  | Abyss        |     |
| Blobfish              | x32         | Midnight  | Abyss        |     |
| Fangtooth             | x32         | Midnight  | Abyss        |     |
| Deep-Sea Lizardfish   | x32         | Midnight  | Abyss        |     |
| Squid                 | x32/x64     | Midnight  | Abyss        |     |
| Viperfish             | x32/x64     | Midnight  | Abyss        |     |
| Dragonfish            | x32         | Midnight  | Abyss        |     |
| Anglerfish            | x32/x64     | Midnight  | Trenches     |     |
| Giant Isopod          | x32         | Midnight  | Trenches     |     |
| Deep-sea sea spider   | x32/x64     | Midnight  | Trenches     |     |
| Pufferfish            | x32         | Abyss     | Abyss        |     |
| Sea Stars             | x16/x32/x64 | Abyss     | Trenches     |     |
| Shrimp                | x16/x32/x64 | Abyss     | Abyss        |     |
| Hatchet Fish          | x32         | Abyss     | Abyss        |     |
| Squid                 | x64         | Abyss     | Abyss        |     |
| Viperfish             | x32         | Abyss     | Abyss        |     |
| Rattail Fish          | x32         | Abyss     | Abyss        |     |
| Dumbo Octopus         | x16/x32     | Abyss     | Trenches     |     |
| Sea Cucumber          | x32         | Trenches  | ---          |     |
| Snailfish             | x32/x64     | Trenches  | ---          |     |
| Japanese Spider Crab  | x64         | Trenches  | ---          |     |
| Bathypterois          | x64         | Trenches  | ---          |     |
| Bassozetus            | x64         | Trenches  | ---          |     |
| Ilyophis              | x64         | Trenches  | ---          |     |
| Coryphaenids Rudis    | x64         | Trenches  | ---          |     |
| Hadal Polychaete Worm | x32/x64     | Trenches  | ---          |     |
|                       |             |           |              |     |

##### Lovecraftian Tell-Signs

| Trait                               | Difficulty |
| ----------------------------------- | ---------- |
| Human Limbs                         | Easy       |
| Large Eyes                          | Easy       |
| Black Tentacles                     | Easy       |
| Slight black particle trail         | Medium     |
| Long/Short Body                     | Medium     |
| Not a registered fish               | Medium     |
| Rigid Movements                     | Medium     |
| 'Glitch' (Happens randomly)         | Hard       |
| Infected (slight green hue, sludge) | Hard       |
| Wrong colors                        | Hard       |

##### Other Icons and pictures needed


| Icon                            | Description                                                                                          | Usage  |
| ------------------------------- | ---------------------------------------------------------------------------------------------------- | ------ |
| Closed Book/Notepad             | Bestiary for fish and info                                                                           | Button |
| Left/Right Arrow Icons          | Used to move between sections of a sector                                                            | Button |
| Harpoon Scope?                  | UI elements around player's cursor                                                                   | HUD    |
| Oxygen Bubbles/Cannister        | UI element for oxygen levels (creative freedom on this)                                              | HUD    |
| Some form of heart of life icon | UI element for keeping track of errors                                                               | HUD    |
| Game Logo                       | Some sort of logo for menus and apps (i'm literally imaging the shark in the forest from jjk modulo) | Logo   |
|                                 |                                                                                                      |        |

## Day 4 - 5/4

- Worked on fish objects- specifically, converted fish to character bodys instead of plain areas for better clicking on physics tick.
- Added a 'fish spawner' that allows for easier time spawning in fish at random locations (as well as having those fish be randomly selected to be evil)
- Added simple fish icons to designate horizontal sprite flipping based on direction
- Created global script specifically for error manger/mistake events, might be used for other data as well in the future.

## Day 5 - 5/5

- Created some new testing art that more closely resembles end scope
- Identified bug where certain fish cannot be clicked- think its related to GUI mouse filter, which has been changed, but will need more testing later
- Added rotation to the fish, so that they look where they are going
- Fixed a bug causing the camera to constantly be lerping/ running unnecessary code
- Added a zoom mechanic, bound to 'right click'
- Added simple game over menu for formatting and testing
- Added simple/subte water waves shader
- Update arrow sprite to more closely represent end goal
- Spotted issue with arrow buttons and fish areas overlapping and triggering at the same time
- Updated 'Fihctionary' sprite
- Added simple bubble effect on click
- Added font- changed any UI that was relevant, and the menus
- Updated 'error' tracker to be a bit more interested- will need more work

## Day 6 - 5/6
- Added camera shake when making a mistake
- Changed oxygen bar to default style due to clipping issue- will update later
- Added class script for button flavoring, such as scale/highlight on hover
- Worked on better list format- still need to adjust position and actually add content
- Fixed bug related to clicking through multiple area2Ds, causing player to error out too fast
- Update test backgrounds to more closely resemble end goal
- Set up timer to actually kick you to game over screen if you run out of time
- Added a 'you win' screen for testing next level progression
- Added a finwalker tracker in top right of screen for debugging/gameplay
- Renamed test environment to sunlight environment- will need to rename certain file paths
- Added a flashlight mechanic, which follows the mouse
- Custom cursor needs to be centered in top left- will re-export later
- Added a 'crack' HUD effect when player makes mistake
- Began creating a fish class for easier method of organizing and spawning fish

## Day 7 - 5/7

- Changed the way game environment works- it is no longer split into sectors but is one giant play area. Camera movement is based on WASD
- Added a camera harness to separate movement from aiming
- Created music for main menu, and each depth. Will import in a future update
- Made some adjustments to scrolling list
- Experimented with main menu- specifically pixel/dither video
- Worked on evil traits, sepcifically otherwordly scales and human limbs

## Day 8 - 5/9
- Fixed some bugs with Fihctionary GUI
- Updated cursor to be correctly position for click and added white border for visibility
- Added backgrounds for each level
- Imported music and added music player for each level
- Swapped flashlight texture to not be pixelated
- Actually created seperate levels and added to main menu
- Reworked the fish spawner/fish object- fish spawner now has less responsibility while fish object dictates necessary changes for evil traits
- Added Lovecraftian Particles as a trait, and to the Fihctionary

## Day 9 - 5/10
- Added 'glitch' evil trait
- Added 'infection' evil trait
- Added 'abnormal size' evil trait
- Added all current evil traits to Fihctionary
- Added all current fish to Fihctionary
- Create a small tutorial at Main Menu

## Day 10 - 5/11
- Added credits button on main menu
- Added small tutorial text in level
- Adjusted position of finwalker tracker -Finished win screen, with main menu button
- Updated error icon
- Added sounds for clicking, eliminating finwalker, and making a mistake
- Added quit button at certain menus
- Added pause menu with quit, main menu, and volume slider
- Added 27 new fish

## Day 11 - 5/13
- Fixed a bug where friendly fish only spawned at center map
- Added all remaining fish to game and Fihctionary
- Adjusted evil fish spawn rate to actually make sense/no longer test parameters
- Added basic particles for killing a finwalker
- Swapped crack texture- seemed to be bogging down performance
- Identified issue with turning off v-sync (caused game to act extremely funny)- leaving v-sync on as default/forced value

- P.S, I noticed lots of weird issues and conflicts when exporting the build- of course on the last day. Most of them were too weird and seemed too indepth to fix on such a tight schedule, so game is being shipped as is.
