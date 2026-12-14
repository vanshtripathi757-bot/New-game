# meshoptimizer evaluation

Repository: https://github.com/zeux/meshoptimizer
Official documentation: https://meshoptimizer.org/
Releases: https://github.com/zeux/meshoptimizer/releases
gltfpack documentation: https://github.com/zeux/meshoptimizer/blob/master/gltf/README.md

## What it does

meshoptimizer is a C/C++ library that optimizes 3D mesh data for rendering efficiency and storage. Its companion command-line tool, gltfpack, optimizes glTF/GLB assets.

Main capabilities include:
- Vertex and index buffer optimization.
- Mesh simplification for lower-detail models (LOD).
- Vertex quantization and geometry compression.
- Mesh/scene deduplication and merging where appropriate.
- Animation data optimization through gltfpack.
- Meshlet and cluster generation for workflows that use them.

## Potential use in this survival game

Use it primarily in the offline asset-preparation pipeline:
- Reduce the size of imported character and environment models.
- Generate simpler LOD versions of distant props.
- Optimize trees, rocks, buildings, and reusable props.
- Reduce mesh storage and improve vertex/index locality.
- Optimize GLB assets before bringing them into Godot.

## Recommended workflow

1. Keep the original source model unchanged.
2. Export a glTF/GLB copy from the modeling tool.
3. Run gltfpack on that copy using conservative simplification and compression settings.
4. Import the optimized GLB into Godot.
5. Compare visual quality, animation, material appearance, file size, memory use, and frame time against the original.
6. Keep the optimized version only if it passes those checks.

Example command from the project's documentation:

```sh
gltfpack -i scene.gltf -o scene_optimized.glb
```

This is an example for a desktop command-line workflow; it is not a command to run inside the Android game.

## Important limitations

- meshoptimizer is an asset-processing library/tool, not a drop-in Godot gameplay plugin.
- The C++ library requires a native build or integration if called directly at runtime. That is not necessary for the recommended offline gltfpack workflow.
- Do not assume every glTF compression extension emitted by a tool is supported by the exact Godot version being used. Test the exported file in the target Godot importer before adopting that option.
- Simplification can damage silhouettes, thin geometry, foliage, or animation quality if settings are too aggressive.
- Overdraw optimization is not universally beneficial on mobile GPUs; measure rather than assume.
- Preserve original assets so optimization can be repeated with different settings.

## Android-first project recommendation

Because this project targets Android and uses a phone-first development workflow, treat meshoptimizer as an optional pre-processing step, not a runtime dependency. If optimized GLB files are supplied, they can be imported and checked in the Godot project. The tool itself is primarily used from a desktop command line; do not make it a required on-device editor step.

## Current project status

meshoptimizer has been researched but is **not installed or integrated** into the game. No models have been processed and no runtime library has been added.

Recommended role: optional offline model optimization, LOD preparation, and asset-size reduction.

## License and attribution

The repository is MIT licensed. If this library is incorporated into the shipped product, follow its license and attribution requirements in the product documentation/credits.

## References

- Source repository: https://github.com/zeux/meshoptimizer
- gltfpack: https://github.com/zeux/meshoptimizer/tree/master/gltf
- Releases: https://github.com/zeux/meshoptimizer/releases
