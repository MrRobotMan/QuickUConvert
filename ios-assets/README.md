# iOS App Store assets

Source/output location for QuickUConvert's App Store Connect marketing
assets (not build artifacts — these are tracked in git).

- `icon/` — the 1024×1024 master app icon (no alpha channel), copied from
  `ios/QuickUConvert/Assets.xcassets/AppIcon.appiconset/icon-1024.png`.
  Apple generates every other icon size from this one.
- `screenshots/en-US/` — App Store screenshots. `fastlane`'s `deliver`
  (see `fastlane/Fastfile`'s `ios release` lane, `screenshots_path`)
  expects flat PNGs directly in this folder (no per-device subfolders);
  it sorts each file to the right device slot by its pixel dimensions.
  Supported sizes (from App Store Connect's upload page):
  - 6.1": 2556×1179 / 1179×2556 — captured (iPhone 16 simulator, created
    specifically for this size — iPhone 17e is a different, smaller
    resolution despite the "6.1-inch" class name): `01-length-6.1in.png`,
    `02-settings-6.1in.png`, `03-mass-6.1in.png`.
  - 6.3": 2622×1206 / 1206×2622 — captured (iPhone 17 simulator matches
    this size exactly): `01-length-6.3in.png`, `02-settings-6.3in.png`,
    `03-mass-6.3in.png`.
- `header/header-5244x2950.png` — App Store product page header image.
- `search-results/search-results-3840x1646.png` — the smaller of the two
  header sizes App Store Connect asks for, used for search results.
  Both generated from `scripts/make_header.py` (a small Pillow script:
  brand gradient + the app icon + wordmark), not hand-made design files —
  regenerate/tweak by re-running it (`python3 ios-assets/scripts/make_header.py
  <width> <height> <output.png>`) if the look needs to change, or replace
  with real design work later.

## Status

All assets above are captured/generated: 6.1" and 6.3" screenshots (3
each), the icon, the header, and the search-results image.
