# AGENTS.md

This file provides guidance to coding agents, including Claude Code (claude.ai/code), when working with code in this repository.

## Vision

A farming/crafting settlement game where the player grows a settlement into a civilization, and math (and its history) is the main tool for solving problems. Examples: scheduling plantings of crops with different growth times to hit a harvest deadline, or scaling a recipe's ingredient counts (addition, then multiplication, then ratios).

## Working with the user

The user makes the design calls. Explain Godot concepts as they come up, and offer options with a recommendation.

Make changes through pull requests instead of committing directly to `main`. Explain what changed, and include captioned screenshots when the change is visible in the game.

In the same pull request, add changes that are visible in the game to the change log in `evolution/`, which Godot ignores:

- Write a dated entry in `evolution/entries/`, with its screenshots in `evolution/images/`.
- In `evolution/README.md`, link to the new entry at the top of the log, and replace the latest screenshots with the new ones.

## Commands

`godot` is not on the PATH. Run these from the project root:

```bash
# Run the game
/Applications/Godot.app/Contents/MacOS/Godot --path .

# Import assets and quit, without opening a window. Run this after adding a script with a class_name.
/Applications/Godot.app/Contents/MacOS/Godot --headless --path . --import

# Check one script for parse errors
/Applications/Godot.app/Contents/MacOS/Godot --headless --path . --check-only --script path/to/file.gd
```

There is no test framework yet.

## Technical decisions

- Godot 4 (currently 4.7), GDScript.
- 3D environment, but all farming/game logic lives on a plain 2D grid (data keyed by grid coordinates). The 3D scene only displays that state.
- Long-term theme: game progression follows the California Common Core State Standards for Mathematics in roughly the same order. Curriculum data should reference the relevant standard.
- Early playable content targets roughly 6th-8th grade math. Younger and older levels come later as content, not a rewrite, so the design has to leave room for the full standards progression.
- Curriculum and content are data-driven: skills are nodes with prerequisites, problem templates, and a reference to the related standard.
- Content files are JSON. One loader checks each file and turns it into a typed Godot object, and the rest of the game only sees those objects, so the format can change later.
- Time only passes when the player sleeps, one day at a time, so players can stop and do the math without being rushed.
- No AI features in the first versions.
- Third-person camera, angled overhead, with a transparent crosshair when placing things.

## Architecture

- `core/`: game rules such as the farm grid, inventory and calendar. Never refers to anything in the 3D scene.
- `world/`: main 3D scene, and the script that draws the grid.
- `player/`: character, camera, and the crosshair, which also uses the selected item.
- `ui/`: hotbar and day panel.
- `.tours/`: a guided tour of the code, for [Program Tour](https://github.com/ExNumberless/program-tour) or CodeTour. Godot ignores it. When you edit the tour, check that every step still points at the right lines.
- `content/`: JSON data files. Only crops so far, curriculum later. Adding a file to `content/crops/` adds its seeds to the hotbar.

`world/world.gd` creates the grid, inventory and calendar and passes them to the nodes that need them. Using a tool turns the targeted point into a grid coordinate. The grid in `core/` updates its data and emits a signal, and `world/` redraws in response.

## First milestone (built)

A small, simple 3D world. The player has a hoe that creates plots on the grid, one tile per use, and a small inventory carrying seeds (unlimited supply for now). Seeds can be planted and show a static marker. No growth, recipes, or deadlines yet.

## Later ideas, not being built yet

- Dragging the hoe to create a rectangle of plots
- A tech tree tied to the history of math
- An LLM-assisted designer that proposes new features as validated data (abilities, crops, events, story beats)
- Shareable feature plugins
- A YouTube channel that documents the game and its puzzles
