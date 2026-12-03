# funkit.io

Funkit is an open-source, Haxe-based rhythm-game engine project for Android,
inspired by the gameplay format of Friday Night Funkin'.

## Project identity

- App name: `funkit.io`
- Android application ID: `app.they.funkit`
- Main language: Haxe
- Framework: HaxeFlixel (OpenFL/Lime)
- Android orientation: landscape
- Source-code license: MIT

## Current status

This repository contains the initial Android/HaxeFlixel application scaffold.
The boot screen is intentionally minimal. Gameplay systems, chart loading,
character definitions, Lua scripting and mod support are not implemented yet.

## Build

The GitHub Actions workflow builds a debug APK when code is pushed to `main`
or when the workflow is started manually.

1. Open the **Actions** tab.
2. Select **Android build**.
3. Run **Build workflow**, or push a commit to `main`.
4. Download the `funkit-android-debug` artifact from the completed run.

For local builds, install Haxe, Haxelib, HaxeFlixel and the Android SDK/NDK,
then run:

```sh
haxelib install flixel
haxelib run lime setup android
haxelib run lime build android -debug
```

See the [HaxeFlixel Android documentation](https://haxeflixel.com/documentation/android/)
for Android toolchain requirements.

## Repository layout

- `source/` — Haxe source code
- `source/states/` — application states
- `assets/` — game assets
- `project.xml` — HaxeFlixel/OpenFL project and Android configuration
- `.github/workflows/android.yml` — cloud Android build

## Licensing

The source code is licensed under MIT. Creative assets are separate and are
not covered by the root MIT license; see [ASSETS-LICENSE.md](ASSETS-LICENSE.md).
