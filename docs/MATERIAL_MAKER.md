# Material Maker evaluation

Repository: https://github.com/RodZill4/material-maker
User manual: https://rodzill4.github.io/material-maker/doc/
Official downloads: https://rodzilla.itch.io/material-maker

## What it does

Material Maker is a Godot-based authoring tool for creating procedural textures and painting 3D models. Its node graph lets an artist combine patterns, noise, shapes, filters, and material properties to produce reusable surface materials.

It is an asset-creation tool, not a runtime game engine plugin. Materials and texture maps are exported and then imported into the game project.

## Potential use in this survival game

Create reusable materials for:
- Ground: soil, mud, grass, gravel, sand.
- Nature: tree bark, leaves, rocks, moss.
- Structures: wood planks, stone, concrete, worn metal.
- Props: backpacks, tools, containers, camp equipment.
- Environment variation: wetness, roughness, color variation, surface wear.

For a mobile target, prefer optimized texture sizes and compressed texture imports. Avoid excessive unique high-resolution materials and unnecessary texture maps.

## Workflow for this project

1. Create or obtain a material in Material Maker.
2. Export texture maps in a Godot-compatible format.
3. Import the maps into Godot.
4. Build a StandardMaterial3D or compatible shader material.
5. Reuse materials across similar objects and profile memory/GPU cost on Android.

Typical PBR maps include albedo/base color, normal, roughness, and optionally ambient occlusion and metallic. Only include maps that the material actually needs.

## Device and workflow limitation

The official project describes desktop downloads; its listed desktop platforms include Windows, Linux, and macOS. Android is not listed as a supported Material Maker editor platform in the project information checked for this evaluation.

Since this game workflow is Android-phone-first and has no PC editor available, do not make Material Maker a required step. We can still use its procedural-material concepts as a reference and create Godot shaders/material resources directly in the project, or import exported texture assets if they are provided.

## Current project status

Material Maker has been researched but is **not installed or added as a game dependency**. No external texture assets or material graphs have been added.

Recommended role: optional offline asset-authoring tool, not a runtime dependency.

## References

- Source repository: https://github.com/RodZill4/material-maker
- User manual: https://rodzill4.github.io/material-maker/doc/
- Official download page: https://rodzilla.itch.io/material-maker
- Latest release information: https://github.com/RodZill4/material-maker/releases
