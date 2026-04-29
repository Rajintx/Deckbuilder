# AGENTS.md

## Project Overview
- **Type**: Godot 4.4 Deckbuilder Game
- **Entry Scene**: `res://src/battle/battle.tscn`
- **Language**: GDScript
- **Engine**: Godot 4.4 (Forward Plus)

## Key Directories
- `src/battle/`: Main battle logic (`battle.gd`, `deck_manager.gd`)
- `src/player/`: Player node and logic
- `src/cards/`: Card definitions (`card.gd`, `attack_card.gd`, `skill_card.gd`)
- `src/enemies/`: Monster logic (`monster.gd`)
- `src/map/`: Map generation and view (`map_view.gd`, `map_generator.gd`)
- `src/common/`: Shared components (`health_component.gd`)
- `src/ui/`: UI scenes and logic (`card_ui.gd`)
- `src/audio/`: Audio manager

## Development Commands
- **Run Game**: Open `project.godot` in Godot Editor and press F5 (Play Scene).
- **Run Battle Scene**: Press F5 while `battle.tscn` is open.
- **Run Map Scene**: Press F5 while `map.tscn` is open.

## Architecture Notes
- **Battle Flow**:
  - `battle.gd` orchestrates turns.
  - `deck_manager.gd` handles draw/discard piles.
  - `health_component.gd` handles damage/block logic.
  - `monster.gd` handles enemy AI (intents).
- **Map Flow**:
  - `map_view.gd` generates and displays the map.
  - `map_generator.gd` creates the node graph.
- **Card System**:
  - Cards are Resources (`card.gd`).
  - Played via `battle.gd` -> `deck_manager.gd`.

## Important Constraints
- **Godot 4.4**: Use GDScript 2.0 syntax (static typing, `@onready`, etc.).
- **Scene Structure**: `battle.tscn` is the main entry point.
- **Health/Block**: Managed by `HealthComponent`.
- **Deck Management**: Managed by `DeckManager` node in `battle.tscn`.
- **Assets**: Background spritesheet located at `assets/sprites/tilesets/spritesheet.png`. Used as `Sprite2D` in `battle.tscn`.
