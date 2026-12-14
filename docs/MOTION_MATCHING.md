# Godot Motion Matching evaluation

Repository: https://github.com/GuilhermeGSousa/godot-motion-matching
Demo: https://github.com/GuilhermeGSousa/godot-motion-matching-demo
Wiki/setup: https://github.com/GuilhermeGSousa/godot-motion-matching/wiki
Releases: https://github.com/GuilhermeGSousa/godot-motion-matching/releases

## What it does

Motion Matching is a character-animation selection technique. It builds a pose database from animation clips, extracts motion features, and periodically selects the animation frame that best matches the character's current movement and trajectory.

The extension integrates with Godot's AnimationTree system. The README says source animations need root motion and a root bone at foot level. It can be combined with more traditional animation techniques such as state machines, blend trees, and IK.

## Potential use in this survival game

- More natural transitions between walking, jogging, turning, and stopping.
- Context-sensitive locomotion for the player character.
- More fluid movement for wildlife and NPCs.
- Better animation continuity when changing movement direction.

This is an animation system, not a terrain, physics, or navigation replacement. Character movement and collision still need to be handled by the game's movement/physics code.

## Compatibility and Android

The repository describes the project as Motion Matching for Godot 4.4. Its GDExtension descriptor sets `compatibility_minimum = "4.4"` and lists Android debug/release libraries, including arm64. This is promising for an Android target, but it does not prove that every current release works on every device or renderer.

The project should use a tagged release compatible with the exact Godot version, rather than assuming the development branch is production-ready. Confirm the release package actually contains the Android arm64 binary referenced by the descriptor.

## Mobile performance and content requirements

Motion Matching relies on an animation dataset and repeated feature queries. For a mobile game:
- Start with a small, curated locomotion dataset.
- Keep query frequency and feature count conservative.
- Use appropriately sized animation clips and avoid loading unnecessary datasets.
- Profile CPU time, memory, and animation quality on the target Android phone.
- Keep a conventional AnimationTree locomotion fallback until the extension is proven stable.

## Current project status

Motion Matching has been researched but is **not installed** in the starter project. No character model, root-motion animation library, pose database, or native extension binaries have been added.

Recommended role: optional advanced locomotion system after the player controller and basic AnimationTree workflow are working.

## References

- Source repository: https://github.com/GuilhermeGSousa/godot-motion-matching
- Release 0.2.1: https://github.com/GuilhermeGSousa/godot-motion-matching/releases
- Godot GDExtension compatibility: https://docs.godotengine.org/en/stable/tutorials/scripting/gdextension/what_is_gdextension.html
