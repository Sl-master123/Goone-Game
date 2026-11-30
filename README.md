<div align="center">

# 🎮 Goone

**A vibrant 2D retro pixel art platformer built with Godot Engine 4.**

[![Godot Engine](https://img.shields.io/badge/Godot-4.x-478CBF?style=for-the-badge&logo=godotengine&logoColor=white)](https://godotengine.org)
[![Platform](https://img.shields.io/badge/Platform-Windows%20%7C%20Desktop-2D3748?style=for-the-badge&logo=windows&logoColor=white)](#)
[![Genre](https://img.shields.io/badge/Genre-2D%20Platformer-FF6B6B?style=for-the-badge)](#)
[![Status](https://img.shields.io/badge/Status-Active%20Development-success?style=for-the-badge)](#)
<img width="1151" height="684" alt="Screenshot 2026-11-30 135214" src="https://github.com/user-attachments/assets/c81d0153-80e4-422c-bd3d-0c710441ffd3" />

<p align="center">
  <a href="#-features">Features</a> •
  <a href="#-controls">Controls</a> •
  <a href="#-getting-started">Getting Started</a> •
  <a href="#-project-structure">Project Structure</a> •
  <a href="#-technologies-used">Tech Stack</a>
</p>

---

</div>

## 📖 Overview

**Goone** is a classic 2D action-platformer game. Navigate dynamic levels, avoid deadly hazards, stomp cunning enemies, and collect gleaming gems as you sprint towards high scores!

---

## ✨ Features

- 🏃 **Responsive Platformer Controller**: Smooth physics-based movement, jumping, falling, and snappy gravity controls.
- 🐸 **Dynamic Enemy AI**: Enemies stay vigilant, detect the player entering their zone, and chase aggressively. Includes stomp-to-defeat mechanics.
- 💎 **Collectibles & Scoring**: Collect gems throughout the world with real-time UI score updates managed by a dedicated `GameManager`.
- 🩸 **Health & Hazard System**: Real-time health tracking and lethal dead zones that trigger respawns/resets upon falling.
- 🎨 **Rich Pixel Art Aesthetics**: Handcrafted levels featuring layered backgrounds, animated sprite sheets, and custom 2D TileSets.
- 🎶 **Atmospheric Audio**: Autoloaded background music and responsive SFX for jumps, pickups, and enemy interactions.
- 🖥️ **Menu & HUD**: Clean main menu interface with Play and Quit options, alongside an in-game HUD showing health and score.

---

## 🕹️ Controls

| Action | Primary Key | Alternative Key |
| :--- | :--- | :--- |
| **Move Left** | `A` | `Left Arrow` |
| **Move Right** | `D` | `Right Arrow` |
| **Jump** | `Space` | `Up Arrow` / `W` |
| **Select / Confirm** | `Enter` / `Space` | Mouse Left Click |

---

## 📁 Project Structure

```text
goone/
├── Assets/
│   └── Sprites/               # Pixel art characters, enemies, tiles, and backgrounds
│       ├── background_/       # Multi-layered sky and dungeon backgrounds
│       ├── objects_/          # Coins, items, interactive blocks
│       └── ...                # Sound effects (.mp3) and sprite sheets
├── Scenes/                    # Game scenes and reusable node templates
│   ├── Game.tscn              # Main playable level
│   ├── Main.tscn              # Start menu screen
│   ├── player.tscn            # Player CharacterBody2D scene
│   ├── Enemy.tscn             # Enemy CharacterBody2D scene
│   └── Gem.tscn               # Collectible gem Area2D
├── Scripts/                   # GDScript game logic
│   ├── player.gd              # Player movement, animation, and health
│   ├── enemy.gd               # Enemy chase AI and damage detection
│   ├── game_manager.gd        # Global score and progression tracker
│   ├── gem.gd                 # Gem pickup trigger
│   └── player_dead_zone.gd    # Fall boundary handling
├── export_presets.cfg         # Platform export presets (Windows, etc.)
├── project.godot              # Godot project configuration
└── README.md
```

---

## 🚀 Getting Started

### Prerequisites

- **[Godot Engine 4.x](https://godotengine.org/download)** (Standard Edition recommended)

### Installation & Running

1. **Clone the repository:**
   ```bash
   git clone https://github.com/<YOUR_USERNAME>/goone.git
   ```

2. **Open the project in Godot:**
   - Launch **Godot Engine 4**.
   - Click **Import**.
   - Browse to the cloned directory and select the `project.godot` file.
   - Click **Import & Edit**.

3. **Play the game:**
   - Press <kbd>F5</kbd> (or the **Play** button in the top-right corner) to run the project.

---
<img width="1150" height="627" alt="image" src="https://github.com/user-attachments/assets/4c42416a-0952-40d9-aa0c-5ec0dee3f317" />
<img width="1153" height="683" alt="image" src="https://github.com/user-attachments/assets/578313fb-166b-40f0-b386-d6d509019b8f" />


## 🛠️ Built With

- **Engine:** [Godot Engine 4](https://godotengine.org/)
- **Language:** GDScript
- **Rendering:** Forward+ (Vulkan / Direct3D 12)
- **Physics:** Godot 2D Physics Engine

---

## 🗺️ Roadmap

- [ ] Add multiple themed levels and boss fights
- [ ] Implement checkpoint system
- [ ] Add power-ups (speed boosts, shields, double jumps)
- [ ] High-score persistent saving
- [ ] Gamepad / Controller support

---

## 📄 License
Vikum Kalhara

This project is open source and available under the [MIT License](LICENSE) (or your preferred license).
