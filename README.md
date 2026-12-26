# Crusader Kings III DLSS 5

<p align="center">
  <img src="resources/CK3DLSS5.jpg" alt="CK3 DLSS 5" width="720">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/release-2.0.0-76B900?style=for-the-badge" alt="Release 2.0.0">
  <img src="https://img.shields.io/badge/Vulkan-1.3-blue?style=for-the-badge&logo=vulkan" alt="Vulkan 1.3">
  <img src="https://img.shields.io/badge/ReShade-6.8-blue?style=for-the-badge" alt="ReShade">
  <img src="https://img.shields.io/badge/DLSS-NVIDIA-76B900?style=for-the-badge&logo=nvidia" alt="DLSS">
</p>

**Version 2.0.0.** NVIDIA DLSS 5 Neural Rendering for the character portraits in
**Crusader Kings III**: more lifelike faces, hair and clothing on every portrait, from your ruler
in the corner of the map to the council and character windows.

<p align="center">
  <img src="resources/ck3-dlss5-comparison.jpg" alt="The same character without and with DLSS 5" width="900">
  <br><sub>The same character in the court scene: vanilla on the left, DLSS 5 on the right (photo mode, <b>End</b>).</sub>
</p>

> [!TIP]
> **For the portrait enhancements, pick the DLSS 5 Extended profile in the installer.** The app
> shows it with an *Experimental* tag because it uses a community DLSS 5 runtime, but it's the
> profile this release was built and tested on.

## What's new in 2.0.0

- **Photo mode for the barbershop and court scene.** These views draw your character as a full
  3D scene rather than a portrait, so DLSS 5 left them alone. Press **End** to run DLSS 5 on the
  whole screen for pose pictures, and **End** again to go back. Hide the UI first; expect about
  15 fps while it's on.
- **Fewer crashes while portraits change.** DLSS 5 is now rebuilt only when the portraits on
  screen need more room, not every time they change. One of those rebuilds could crash the game.
- **Cleaner installer.** The developer FSR measurement panel no longer appears in released
  packages, where its tools aren't included.
- **Runtime downloads work again.** If a package is missing its bundled DLSS files, the installer
  fetches the reviewed DLSS 5 runtimes again; a change on the download host had stopped that.
- **Optional newer DLSS 5 runtime for testing.** A DLSS 310.9.16 pair for RTX 20/30/40/50 cards
  can be selected for test builds. It has not been validated in CK3 yet; the default is unchanged.

## What's new in 1.0.7

- **Experimental upscaling tests for developers.** The installer has a new panel for trying FSR 3.1
  and FSR 1 upscaling alongside DLSS 5 portraits. It only works from a source checkout with the
  local measurement tools staged, and the upscaling is still being tuned. Normal play and the
  install profiles are unchanged.

## What's new in 1.0.6

- **Portrait mode is finished.** DLSS 5 now enhances the portrait images themselves, and the game
  draws them as usual. The square box that used to surround characters on the map and in windows
  is gone.
- **Hovering stays enhanced.** Moving the mouse over your ruler's portrait no longer switches
  DLSS 5 off for a moment.
- **Playable on mid-range cards.** About 42 fps on an RTX 3060 with DLSS 5 on, where running it on
  the whole screen gave about 15 fps. CK3 still starts in seconds.

## What you need

- Crusader Kings III (Steam, Windows)
- An NVIDIA RTX graphics card (RTX 20 series or newer)
- An up-to-date NVIDIA driver

## Install

1. Close Crusader Kings III and the Paradox launcher.
2. Download **`CK3-DLSS.zip`** from the [latest release](../../releases/latest) and extract it
   anywhere, for example your Downloads folder.
3. Open the **`tools`** folder, then **`CK3-DLSS-Installer`**, and double-click
   **`CK3 DLSS Installer.exe`**. Everything else is done from this app.
4. Check that the app found your CK3 folder, select **DLSS 5 Extended**, tick the license box and
   press **Install**. The app copies everything into your CK3 folder for you.
5. Press **Launch CK3**.

You don't need to copy any files yourself.

## Play

Start the game from the installer with **Launch CK3**, or with **`Launch CK3 with DLSS.cmd`** in
your CK3 folder.

> [!NOTE]
> Steam's normal **Play** button starts CK3 without DLSS.

| Key | What it does |
|---|---|
| **F6** | Turns DLSS 5 on or off, so you can compare. |
| **End** | Photo mode: DLSS 5 on the whole screen, for the barbershop and court scene. Press again to go back. |
| **Home** | Opens the ReShade menu. DLSS settings are on its **Add-ons** tab, including a **Photo mode** checkbox. |
| **F5** | Takes a screenshot through the DLSS 5 add-on. |

DLSS 5 shows on the portraits only; the map and interface keep CK3's own look. The enhanced
portraits appear as soon as a portrait is on screen. On the loading screen, the very tall
portraits stay as the game draws them.

For pose pictures in the barbershop or the court scene, hide the UI and press **End**. Photo mode
runs DLSS 5 on the whole screen, so it's slow (about 15 fps on an RTX 3060) and it would also
change any UI text left visible. It always starts off and is not saved between sessions.

## Profiles

| Profile in the app | What it does |
|---|---|
| **DLSS 5 Extended** | **Use this one.** DLSS 5 Neural Rendering on the character portraits. Runs on more cards than NVIDIA's preview through the ShortFuse runtime (tested on an RTX 3060). |
| DLSS 4.5 | Model M anti-aliasing across the whole screen at native resolution, no portrait enhancement. The app tags it *Recommended* as the safe fallback if DLSS 5 doesn't run on your card. |
| DLSS 5 | NVIDIA's signed DLSS 5 runtime, for cards its preview supports. |
| Native Streamline | Developer testing only. Not for normal play. |

To change profiles, close CK3, open the installer again, pick another profile and press
**Install**.

## Uninstall

Open the installer and press **Uninstall**. It puts CK3's original renderer setting back and
removes every file it added. Your saves and the game's own files are not touched.

## Troubleshooting

| Problem | Fix |
|---|---|
| Barbershop or court scene looks unchanged | Portrait mode only enhances portraits. Hide the UI and press **End** for photo mode. |
| No ReShade menu, or portraits look unchanged | Start the game with **Launch CK3** in the installer, not Steam's Play button. Press **F6** in case DLSS 5 was switched off. |
| The installer can't find CK3 | Point it at the folder Steam opens from **Crusader Kings III → Manage → Browse local files**. |
| "Validation failed" | Close CK3, press **Install** again in the installer. |
| Low frame rate | Make sure you picked **DLSS 5 Extended**, which only processes the portraits. If your card still struggles, press **F6** or switch to the DLSS 4.5 profile. |
| RHI or ReShade asks to replace `dxgi.dll` | Say no for CK3. This package's `dxgi.dll` is required. RHI itself can stay installed. |
| You want your game back right away | Press **Uninstall** in the installer, then play from Steam. |

Don't combine this with OptiScaler, NVIDIA Smooth Motion, or another DLSS or ReShade injector for
CK3.

If you report a problem, please include these files from your CK3 `binaries` folder:
`dlss-active\dlss5-feed.log`, `dlss5-vulkan\feed-vk-layer.log`, `dlss5-dxgi.log` and `ReShade.log`.

## Good to know

- It switches CK3's renderer to **Vulkan**. Uninstall puts your previous setting back.
- It does not replace `ck3.exe`, installs nothing system-wide, and does not affect other games.

## For developers

Design notes and test logs are in [`docs/`](docs):

- [frontier4milestone.md](docs/frontier4milestone.md): the portrait-texture state (1.0.6) and what
  it took to get there.
- [frontier.md](docs/frontier.md), [frontier2.md](docs/frontier2.md),
  [frontier3.md](docs/frontier3.md): the portrait-mode work, measurements and test logs, step by step.
- [architecture.md](docs/architecture.md): how the DXGI bridge, Vulkan layer, feeder and profiles
  fit together, plus the package layout.
- [UPSTREAM-COMPAT-TESTING.md](docs/UPSTREAM-COMPAT-TESTING.md) and
  [UPSTREAM-REVIEW-2026-10-02.md](docs/UPSTREAM-REVIEW-2026-10-02.md): upstream fixes ported and
  how they were verified.
- [FSR31-VEGA-OFFLOAD.md](docs/FSR31-VEGA-OFFLOAD.md): the experimental FSR upscaling measurements.

Build the feeder and layer from this checkout (Visual Studio 2022 Build Tools, NGX SDK under
`external\ngx`, Vulkan headers under `external\vulkan`):

```cmd
build-local-current-tree.cmd
layer\build-layer-local.cmd
```

Outputs: `build\dlss5-feed.addon64`, `layer\VkLayer_feed_vk.dll`, `layer\dxgi.dll`. Copy a new
feeder to `ck3-package\binaries\dlss-payload\` to ship it; the package builders fall back to the
layer and `dxgi.dll` committed in `ck3-package\binaries`. `Build-Installer-GUI.ps1` builds and
tests the installer app into `ck3-package\tools\CK3-DLSS-Installer`. Releases are built by the
**Installer GUI** workflow from `ck3-package` and `installer-gui`.

To try the untested DLSS 310.9.16 runtime pair, build a test bundle with
`Build-CK3-Complete-Test.ps1 -ExtendedNr 310.9.16-RTX20-50`.

## Credits and licenses

Built on DLSS5 Feeder, ReShade, VORT shaders, RenoDX and RHI, Lilium HDR shaders, and NVIDIA DLSS.
See [`THIRD-PARTY-NOTICES.md`](ck3-package/THIRD-PARTY-NOTICES.md) and
[`THIRD-PARTY-LICENSES`](ck3-package/THIRD-PARTY-LICENSES).

The original code and application in this repository are licensed under
[GNU GPL v3.0](LICENSE) (`GPL-3.0-only`). The MIT license and copyright notice for
Jean-Laurent ROUZIES' original DLSS5 Feeder contributions are preserved in
[`Jean-Laurent-Rouzies-MIT.txt`](ck3-package/THIRD-PARTY-LICENSES/Jean-Laurent-Rouzies-MIT.txt);
that notice does not make the entire repository MIT-licensed. Third-party components, SDKs,
runtime files, and assets retain their own licenses or distribution restrictions and are not
relicensed by this repository's license.

## Screenshots

| Vanilla | DLSS 5 |
| :---: | :---: |
| [<img src="resources/normal.png" alt="The same court scene without DLSS 5">](resources/normal.png) | [<img src="resources/dlss5.png" alt="The same court scene with DLSS 5">](resources/dlss5.png) |
