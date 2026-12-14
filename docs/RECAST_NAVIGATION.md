# Recast Navigation evaluation

Repository: https://github.com/recastnavigation/recastnavigation
Official documentation: https://recastnav.com
Godot navigation guide: https://docs.godotengine.org/en/stable/tutorials/navigation/navigation_using_navigationmeshes.html

## What it does

Recast builds navigation meshes (navmeshes) from level geometry. Detour loads and queries those meshes at runtime for pathfinding. Additional modules provide tiled navigation data streaming and crowd/agent movement with collision avoidance.

A navmesh is a simplified map of where an AI agent can walk. It is not the game's collision mesh and should not replace physics collision.

## Potential use in this survival game

- NPCs finding paths around trees, rocks, buildings, and terrain.
- Wildlife navigating between areas.
- Companion or villager navigation.
- Navigation across streamed world regions, if the game grows large enough.

## Important distinction for Godot

Godot 4 already provides built-in 3D navigation nodes and APIs, including NavigationRegion3D, NavigationAgent3D, NavigationMesh, and NavigationServer3D. Use these first for the starter project rather than importing and compiling the standalone C++ Recast/Detour library.

Recast's algorithms and architecture are useful as a reference for understanding navmesh generation, agent dimensions, walkable slopes, step heights, tiled navigation, and path queries. A separate Recast integration would only be justified if the built-in Godot navigation system cannot meet a demonstrated requirement.

## Mobile performance notes

- Bake navigation data during development where possible, not repeatedly at runtime.
- For large worlds, split navigation into manageable regions and update only what changed.
- Keep agent counts and path-query frequency under control.
- Reuse paths and avoid recalculating every frame.
- Profile navigation with the actual Android target device.

## Current project status

Recast Navigation has been researched but **not added as a native dependency**. The planned baseline is Godot's built-in navigation system. No enemy/NPC AI or navigation scenes have been implemented yet.

## References

- Recast & Detour overview: https://github.com/recastnavigation/recastnavigation
- Navmesh concepts: https://recastnav.com
- Godot navigation meshes: https://docs.godotengine.org/en/stable/tutorials/navigation/navigation_using_navigationmeshes.html
