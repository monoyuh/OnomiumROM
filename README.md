# OnomiumROM

Extremely minimal, fast Android 11 ROM for Redmi Note 8/8T (`ginkgo`/`willow`, trinket/sm6125).

## Profiles

| Profile | Goal | Default |
|---|---|---|
| `performance` | Max usable speed, low latency, aggressive boosts within safe limits | - |
| `balanced` | Extremely stable daily driver, smooth, no risky tuning | yes |
| `battery` | Strong battery saving, restrained clocks/boosts/background work | - |

## Status

Bootstrap stage. This repo will define the ROM manifest, device integration, and profile system on top of Android 11.

## Layout (planned)

- `manifest/` - repo manifest / roomservice
- `device/` - willow/ginkgo device integration notes/overlays
- `profiles/` - performance/balanced/battery profile definitions
- `scripts/` - build/apply helpers
- `docs/` - decisions, flashing, build notes
