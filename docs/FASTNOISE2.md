# FastNoise2 evaluation

Upstream library: https://github.com/Auburn/FastNoise2
Godot GDExtension port: https://github.com/Zylann/godot_fast_noise_2
FastNoise2 documentation: https://github.com/Auburn/FastNoise2/wiki

## What it does

FastNoise2 is a modular, node-graph-based procedural noise library written in C++17. It uses SIMD acceleration where supported and includes coherent noise types (Perlin, Simplex, Value, Cellular), fractals (FBm, Ridged), domain warping, blending, and modifiers. It can generate 2D, 3D, and 4D noise and supports parallel generation.

Noise is a mathematical signal used to create natural-looking variation. It can drive terrain height, biome masks, rock distribution, vegetation placement, cave density fields, and procedural textures.

## Potential use in this survival game

- Generate height variation for terrain.
- Create biome masks for forest, grassland, rocky areas, and wet ground.
- Vary tree, rock, and foliage placement.
- Generate 3D density fields for voxel terrain and cave layouts.
- Create procedural texture patterns.
- Use deterministic seeds so the same world can be regenerated.

## Important: FastNoise2 is not itself a terrain engine

It generates noise values. Another system must turn those values into terrain, meshes, voxel data, or textures. It can complement Voxel Tools or a custom terrain generator; it does not replace Terrain3D or Voxel Tools.

## Godot integration findings

A community GDExtension port exists:
https://github.com/Zylann/godot_fast_noise_2

Its README states:
- Godot 4.4+.
- Explicitly marked work-in-progress.
- Bundles FastNoise2 0.10.0-alpha.
- Release packages are distributed separately.
- The README does not provide a completed GDScript example.
- It requires calling `update_generator` after changing settings.
- The upstream FastNoise2 library itself lists Android support, but that does not by itself prove that the Godot port's release archive includes a working Android arm64 binary.

Therefore, treat Android integration as unverified until the exact GDExtension release package is checked for Android arm64 libraries and tested in the target Godot version.

## Phone-first workflow recommendation

The upstream repository provides a browser-based Node Editor (WASM), which can be used to explore and design noise graphs without installing the desktop editor:
https://auburn.github.io/FastNoise2/

The browser tool can help author node graphs, but it does not automatically connect to the Godot project on the phone. Exported node graph data still needs a compatible runtime integration.

## Performance and implementation notes

- Generate data in batches using grid or position-array APIs; avoid repeated single-point calls in tight loops.
- Generate chunks asynchronously where the terrain system supports it.
- Cache generated results when practical.
- Use deterministic seeds for repeatable world generation.
- Limit noise octaves and sampling density on mobile.
- Profile generation time and memory on the target Android device.

## Current project status

FastNoise2 has been researched but is **not installed or integrated** into the starter project. The Godot GDExtension port is also not installed. No terrain generator or noise graph has been added.

Recommended role: optional procedural-noise backend, especially if we choose Voxel Tools or build custom procedural biomes/terrain. First compare it with Godot's built-in FastNoiseLite and verify Android binaries before adding another native dependency.

## References

- FastNoise2 source: https://github.com/Auburn/FastNoise2
- FastNoise2 wiki: https://github.com/Auburn/FastNoise2/wiki
- FastNoise2 Godot extension: https://github.com/Zylann/godot_fast_noise_2
- FastNoise2 web node editor: https://auburn.github.io/FastNoise2/
