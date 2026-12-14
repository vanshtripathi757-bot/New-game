# O3DE (Open 3D Engine) evaluation

Repository: https://github.com/o3de/o3de
Official documentation: https://docs.o3de.org/
Supported platforms: https://docs.o3de.org/docs/welcome-guide/supported-platforms/
Android build guide: https://docs.o3de.org/docs/user-guide/platforms/android/

## What O3DE is

O3DE is a complete open-source 3D game engine, not a small plugin or a library to add to a Godot project. It includes its own editor, asset pipeline, rendering, physics, animation, navigation, audio, scripting, and project build systems.

Its ecosystem includes systems such as PhysX, Recast Navigation, and EMotionFX. Those are engine-integrated systems, not standalone assets that can simply be copied into Godot.

## Relevance to this project

O3DE is useful to study as a reference for:
- Large-world and open-world engine architecture.
- Asset processing and streaming.
- Entity/component design.
- Animation, physics, and navigation integration.
- Production game build pipelines.

It is not a Godot addon. Migrating the current project to O3DE would mean changing engines and rebuilding the project architecture and content pipeline.

## Android support versus Android-only development

O3DE lists Android as a target platform, but its editor/development host platforms are Windows and Linux; macOS development is experimental. Android packaging requires the O3DE asset processor, Android SDK/NDK, Gradle, and native compilation. The official Android guide requires desktop build tooling and asset processing.

The current O3DE system requirements list a minimum 16 GB RAM, a supported x86-64 development CPU, a compatible GPU, and 40 GB or more of free disk space for the prebuilt installation (source builds can require substantially more). These requirements are far beyond the project's phone-only development setup.

Therefore, Android export support does not mean O3DE can be installed and used as a full game editor on an Android phone.

## Recommendation for this Godot project

Do **not** migrate this project to O3DE and do not add O3DE source code to the Godot repository. Continue with Godot 4 and select only the specific compatible tools/addons the game needs.

Use O3DE as an architecture and feature reference. If a particular O3DE subsystem is useful, evaluate its underlying standalone project separately, checking its license, Godot integration, Android ABI binaries, and version compatibility.

## Current project status

O3DE has been researched but is **not integrated** into the Godot project. No O3DE source, binaries, assets, or engine modules have been copied into this repository.

## References

- O3DE source: https://github.com/o3de/o3de
- System requirements: https://docs.o3de.org/docs/welcome-guide/requirements/
- Supported platforms: https://docs.o3de.org/docs/welcome-guide/supported-platforms/
- Android support: https://docs.o3de.org/docs/user-guide/platforms/android/
