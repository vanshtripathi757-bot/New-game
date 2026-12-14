# 3D Survival Game

An Android-first 3D survival game prototype built with **Godot 4**. The project is being developed in small, reviewable GitHub commits.

## Current status

- [x] Initial Godot project structure
- [x] Basic 3D test scene
- [x] Player movement prototype
- [ ] Mobile touch controls
- [ ] Terrain3D integration
- [ ] Survival systems (health, stamina, hunger, thirst)
- [ ] Inventory and crafting
- [ ] World streaming and save system
- [ ] Android performance pass

## Open the project

Open this repository folder in Godot 4.x and run the project. The current scene is a lightweight placeholder environment, not the final world or final graphics.

## Terrain3D

Terrain3D is a native C++ GDExtension for Godot 4. It must be installed with a binary build compatible with the exact Godot version and target platform. The integration guide is in [docs/TERRAIN3D_SETUP.md](docs/TERRAIN3D_SETUP.md).

Do not assume that copying the extension descriptor alone installs the plugin; the matching native library and addon files are also required.

## Project structure

```
project.godot
scenes/
  main.tscn
scripts/
  player.gd
docs/
  TERRAIN3D_SETUP.md
```

## Development principles

- Android-first controls and performance.
- Modular gameplay systems.
- Placeholder assets until final art is ready.
- Keep each feature independently testable.
