# GameDev Agent Skills evaluation

Repository: https://github.com/gamedev-skills/awesome-gamedev-agent-skills
Catalog: https://gamedev-skills.github.io/awesome-gamedev-agent-skills/
Installation guide: https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/docs/INSTALLATION.md
License: Apache-2.0

## What this repository provides

This repository is a collection of Agent Skills: focused Markdown playbooks that an AI coding agent reads when a task needs them. It contains a router plus specialized skills for multiple engines, disciplines, genres, and workflows. It is not a game engine, runtime plugin, or source-code framework.

The router detects the project engine from files such as `project.godot`, reads the project's pinned engine version, classifies the requested task, and selects a minimal set of skills. The collection includes Godot-specific skills, cross-engine disciplines, and a survival-crafting genre skill.

## Relevant skills for this Godot survival game

Use these as task-specific references when working on the corresponding feature:

| Project task | Skill(s) |
|---|---|
| Godot 3D scene, camera, lighting, materials | `godot-3d-essentials` |
| GDScript and scene structure | `godot-gdscript`, `godot-nodes-scenes` |
| Physics and Jolt | `godot-physics`, `physics-tuning` |
| Character animation | `godot-animation` |
| NPC / creature AI | `game-ai`, `ai-behavior-trees-utility-ai` |
| Procedural terrain / biomes | `procedural-gen` |
| Survival loop, gathering, crafting, needs, base building | `survival-crafting` |
| Inventory and HUD | `game-ui-ux`, plus relevant Godot UI skill |
| Performance and Android frame budget | `performance-optimization` |
| Save/load | `save-systems` |
| Testing | `godot-gdscript-headless-testing` |
| Export | `godot-export` |

Do not load all skills for every request. Select only the engine skill and the few task/genre skills needed for the current feature.

## Version compatibility warning

The repository's current catalog is checked against newer engine releases (its README lists Godot 4.7.2). This project's `project.godot` does not yet pin an exact Godot version. Do not copy version-specific APIs blindly. Before using a skill:
1. Determine the exact Godot version used by the project.
2. Compare it with the skill's stated baseline and version notes.
3. Verify version-sensitive APIs against the matching official Godot documentation.
4. Run project checks/tests where a Godot runtime is available.

Existing projects should keep their pinned engine version unless the user explicitly asks to migrate.

## How this can be used in our workflow

When the user asks for a game feature, inspect the current project and fetch only the relevant `SKILL.md` files from this repository. Apply their workflow, implementation patterns, gotchas, and verification checklist while making changes in the game repository.

This is using the repository as task-specific development guidance. It does not mean the entire collection has been installed permanently into ChatGPT or into the game project.

The upstream universal installer uses the `skills` CLI and requires Node.js 22.20 or later. That is intended for a local supported coding-agent environment; it is not required for this GitHub-based workflow.

## Current project status

The skills repository has been evaluated. **No skills have been copied into the game repository and no installer has been run.** The plan is to read the smallest relevant set on demand and keep the Godot project itself free of unrelated agent tooling.

## References

- Source repository: https://github.com/gamedev-skills/awesome-gamedev-agent-skills
- Router: https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/router/SKILL.md
- Godot skill catalog: https://github.com/gamedev-skills/awesome-gamedev-agent-skills/tree/main/skills/godot
- Survival-crafting skill: https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/skills/genres/survival-crafting/SKILL.md
- Installation: https://github.com/gamedev-skills/awesome-gamedev-agent-skills/blob/main/docs/INSTALLATION.md
