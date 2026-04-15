# AGENTS.md

## Repository Overview

This is a **Battle Brothers** mod project containing the "BBStories Barbarian Warband Origin" (`mod_bbstories_barbarian_warband`) and an optional rework patch (`mod_bbstories_bw_rework_patch`). All game logic is written in **Squirrel** (`.nut` files).

## Structure

```
scripts/                     # Main mod scripts (auto-included by the game)
  !mods_preload/             # Mod registration and global hooks
  scenarios/world/           # Scenario definitions
  skills/                    # Traits, perks, actives, backgrounds
  items/                     # Weapons, armor, misc items
  events/                    # Event definitions

mod_bbstories_bw_rework_patch/  # Patch/overlay mod (optional)
  hooks/                     # Targeted hooks into the main mod
  load.nut                    # Patch entry point
```

## Two-Mod Architecture

- **`mod_bbstories_barbarian_warband`** (id: `mod_bbstories_barbarian_warband`): The core origin mod. Loads first, registers ambitions hooks and scenario.
- **`mod_bbstories_bw_rework_patch`** (id: `mod_bbstories_bw_rework_patch`): An optional patch that hooks specific skill/item/scenario classes from the main mod. Loads after `mod_legends`, `mod_msu`, and the main mod.

## Dependencies

- Main mod requires: `mod_legends >= 19.3.14`, `mod_modern_hooks >= 0.4.1`
- Patch requires: `mod_legends >= 19.3.5`, `mod_modern_hooks >= 0.4.0`, `mod_msu >= 1.2.7`, `mod_bbstories_barbarian_warband`

## Code Conventions

- All BBStories files prefixed with `bbstories_`
- Global namespace uses `::` (e.g., `::Hooks`, `::Legends`, `::new`)
- Mod constants defined as `::BBStories_BarbarianWarband` and `::BBStoriesBWRP`
- Hook pattern: `::mods_hookExactClass("path/to/class", function(o) { ... })`
- Preload hooks registered via `::BBStories_BarbarianWarband.HooksMod.queue(">mod_legends", fn)`
- `::include("relative/path")` for file loading

## Scenario Detection

Use `isOrigin()` helper (defined in preload) to check if player is running this origin:
```squirrel
if (isOrigin.call(this)) { ... }
```
Checks `World.Assets.getOrigin().getID() == "scenario.bbstories_barbarian_warband"`.

## Art Generation

- `art_generation/blocker_art_prompts.md` contains AI image generation prompts
- **Do not** update live script icon paths until generated PNGs actually exist in the mod
- Pending art blocks are listed at the bottom of `blocker_art_prompts.md`

## No Build/Test Commands

This is a pure scripting mod. There are no npm scripts, linters, or test runners. Validation is manual (load in-game).
