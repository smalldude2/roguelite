# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Godot 4.6 2D platformer game built with GDScript. Uses a component-based architecture where the player entity is composed of reusable system nodes.

## Commands

- **Run Game**: Open project in Godot editor and press F5, or launch via command line:
  ```bash
  godot --path .
  ```
- **Open Editor**:
  ```bash
  godot --editor --path .
  ```

## Architecture

### Component System
The player (`scenes/player.tscn`) uses a composition pattern with four component nodes:

1. **InputComponent** (`scripts/input_component.gd`) - Reads keyboard input (A/D, Arrow Keys, W/Space for jump) and exposes `direction` and `jump_pressed`
2. **GravityComponent** (`scripts/gravity_component.gd`) - Applies gravitational force to velocity
3. **MovementComponent** (`scripts/movement_component.gd`) - Handles horizontal movement with acceleration and vertical jumping
4. **HealthComponent** (`scripts/health_component.gd`) - Manages health state, damage, healing, and invincibility frames

### Scene Structure
- `scenes/game_controller.tscn` - Main scene (uid://j0y8vhd36t71), contains World node with Player, Camera2D, and Ground
- `scenes/player.tscn` - Player CharacterBody2D with component children
- `scenes/ground.tscn` - TileMapLayer for terrain

### Key Patterns
- Components are plain `Node` types with exported variables for configuration
- Physics processing happens within `_physics_process` functions found within scripts attached to various nodes, delegating to components
- HealthComponent uses signals (`health_changed`, `damaged`, `healed`, `died`) for reactive programming

## Configuration
- Input actions defined in `project.godot`: "Move Left", "Move Right", "Jump"
- Player assets: `assets/player/`
- Tileset: `assets/tiles/`
