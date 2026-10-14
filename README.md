# SphereBall

![SphereBall demo](demo.gif)

A 3D game made in Godot 4.6 (Forward+), where you control a ball that has to reach the end of each level without falling off or getting caught by the ghost.

## About the Game

A simple platformer/puzzle game: the ball moves through physics (RigidBody), and over the course of the levels you run into several obstacles: trampolines that launch you into the air, fans that generate wind currents and push you around, and a ghost that chases you and ends the game if it catches you. Some obstacles (the fans) can be turned off by pressing buttons scattered around the level, which turns some sections into small puzzles. When you reach the end of a level you move on to the next one, and your progress is saved automatically.

## Tech Stack

- Godot Engine 4.6
- Jolt Physics (physics engine)
- GDScript

## Project Structure

- `Scene/` - game scenes (levels, menus, objects)
- `Scripturi/` - GDScript files with the game logic
- `Modele/` - 3D models (.glb)
- `Imagini/` - textures, HDRIs, UI images
- `Sunete/` - sound effects
- `project.godot` - Godot project configuration file

## Getting Started

1. Install Godot 4.6 or newer ([godotengine.org/download](https://godotengine.org/download)).
2. Clone the repository:

```
   git clone https://github.com/AlexGP32/SphereBall.git
```

3. Open Godot, click Import and select the project folder (the one containing `project.godot`).
4. Press F5 to run the game.

## Levels

There are 2 levels (Lvl1, Lvl2), each with its own obstacles and puzzles.
