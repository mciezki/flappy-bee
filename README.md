# Flappy Bee - Godot 4.6 2D Arcade Game

![Start](assets/highlights/start.png)

## Overview

Flappy Bee is a complete, polished 2D arcade game built in Godot 4.6. Inspired by the classic Flappy Bird mechanics, this project features a fully animated pixel-art bee navigating through an infinitely generating forest of obstacles. It showcases modern Godot development practices, including signal-driven UI, global state management, and persistent data saving.

## Core Features

- **Classic Arcade Physics:** Fluid, gravity-based movement. The player character (a bee) smoothly rotates its pitch based on its vertical velocity (using delta-time interpolation) to simulate natural flight and diving.
- **Infinite Level Generation:** Obstacles (logs/pipes) are spawned dynamically ahead of the player using an optimized pooling and deferred spawning approach, preventing stuttering and memory leaks.
- **Animated Protagonist:** Features a custom pixel-art bee with ping-pong animation looping for organic, lifelike wing movement.
- **Robust State Management:** The game flow (Start Menu, Active Gameplay, Game Over, Retry) is handled cleanly via a Global Singleton (Autoload), preventing race conditions during scene reloads.
- **Event-Driven UI:** The user interface reacts instantly to gameplay events using Godot's Signal system, ensuring high performance by eliminating unnecessary frame-by-frame UI polling.
- **Persistent High Scores:** The game automatically saves the player's best score locally using the FileAccess class, ensuring records are kept even after the application is closed.

![Gameplay](assets/highlights/gameplay.png)

- **Modern Parallax Backgrounds:** Utilizes Godot 4.6's Parallax2D nodes grouped under a single wrapper for an effortless, infinitely scrolling multi-layered background (Sky, Mountains, Forest) with independent scrolling speeds.
- **Uninterrupted Audio:** Background music is handled by a dedicated Global Autoload, allowing the track to loop seamlessly even when the main game scene is instantly reloaded upon death.

![Game Over UI](assets/highlights/over.png)

## Technologies Used

- **Engine:** Godot Engine 4.6
- **Language:** GDScript
- **Art Style:** 8-bit / 16-bit Pixel Art
- **Audio:** Chiptune / Retro SFX

## How to Play

1. Launch the game to see the Main Menu.
2. Press the Start button (or hit Space/UI Accept) to begin flying.
3. Tap Space (or your defined jump action) to flap your wings and gain altitude.
4. Avoid colliding with the top or bottom logs.
5. Pass through the gaps to earn points.
6. If you crash, check your Current Score against your Best Score, and hit Retry to try again!
