# FSR comparison, 2026-12-18

Source: `binaries/fsr-measurements/comparison-20261218-052221.json` in the game folder (captured 11:22 UTC). Setup: one RTX 3060 doing both the rendering and the processing, a 1920x1080 window, the DLSS 5 Extended profile with portrait texture mode on, the private measurement save `scene.ck3`, game input frozen, 30 seconds per mode. All three rows have `ViewChanged: false`, so they are comparable. Frame times are CPU present-to-present.

| Mode | Scene render | Upscale | Median FPS | Median ms | p95 ms | p99 ms | FSR GPU ms | Frames |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Native | 1920x1080 | none | 44.1 | 22.69 | 24.10 | 25.38 | none | 1346 |
| Off (game upscale) | 1344x756 (0.7) | FSR 1 EASU + RCAS, RCAS on portraits | **32.1** | **31.15** | 35.02 | 39.31 | not measured | 940 |
| Dedicated | 1280x720 | FSR 3.1.3 in-process (`VK_LAYER_ck3_fsr`) | 48.4 | 20.67 | 22.28 | 24.38 | 0.93 | 1462 |

## Findings

1. **The game-upscale mode is now slower than native.** At 31.15 ms it takes 8.46 ms (37%) longer per frame than native, even though it renders 49% of native's pixels. On 2026-11-06 the same mode with the game's bilinear upscale ran at 15.68 ms, against 21.59 ms for native. This is the first live run of the FSR 1 EASU + RCAS path, which 1.0.7 only compiled. That path, the portrait RCAS, or the 0.7 scale with a 700k budget is the regression. The run records no GPU time for the FSR 1 passes, so this data can't separate them. A rerun with `-NoSpatial` would settle it.
2. **FSR 3.1.3 still pays off, but by less.** Dedicated saves 2.02 ms against native (+10% fps). In November it saved 4.83 ms (+29%). FSR's own GPU cost is unchanged (0.93 ms now, 0.91 ms in November), so the smaller gain is in the rest of the frame. Native also slowed a little, from 21.59 ms to 22.69 ms.
3. **Dedicated has the best tail.** Its p99 is 24.38 ms, against 25.38 ms for native and 39.31 ms for Off.
4. **Offloading FSR to Vega is still pointless here.** On the RTX 3060 it costs under 1 ms, so moving it can save at most about 0.9 ms. That matches the [November conclusion](FSR31-VEGA-OFFLOAD.md).

## Next

- Before relying on the game-upscale mode, rerun Off with `-NoSpatial`, then with the bilinear upscale and no portrait RCAS, to find which part costs the 8+ ms.
- The tools remain developer-only: the installer hides the FSR panel unless they are staged.

Per-mode reports and screenshots are under `binaries/fsr-measurements/<session>/` in the game folder: Native `aa6596a6…`, Off `334261f4…`, Dedicated `417fb061…`.
