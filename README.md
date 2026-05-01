# OinkJam2_Finwalkers
Repo for Finwalkers, an entry for Oink Game Jam 2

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
