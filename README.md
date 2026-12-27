# SpaceAce

A classic top-down space shooter made with Godot, developed for a Godot course. Blast enemy ships and asteroids, grab power-ups and survive for the highest score you can.

## Screenshots


| Gameplay | Game over |
|:---:|:---:|
| ![Gameplay](screenshots/gameplay.png) | ![Game over](screenshots/game_over.png) |

## Features

- Repeating enemy waves that follow set flight paths
- Enemy fire, including homing missiles
- Drifting asteroids
- Power-ups that restore health
- Health bar and score counter
- Explosions, sound effects and music
- Object pooling for projectiles and effects

## Controls

| Input | Action |
|---|---|
| W / A / S / D | Move the ship |
| Space | Shoot |
| Esc | Restart the game |

## Getting started

You need [Godot 4.8](https://godotengine.org/download).

```bash
git clone https://github.com/ChamalInd/SpaceAce.git
```

1. Open Godot and click **Import**.
2. Select `project.godot` in the `SpaceAce` folder.
3. Press **F5** to run the game.

## How to play

Fly around the screen, dodging enemy fire and asteroids while shooting back. Collect power-ups to recover health. The game ends when your health runs out; press Esc to play again.

## Project structure

```
SpaceAce/
├── assets/      # Fonts, images, sounds and textures
├── classes/     # Object pooling, waves and helpers
├── components/  # Health bar, hit box, movement and shooting
├── globals/     # Autoload: signal hub
└── scenes/      # Game scenes and their scripts
```
