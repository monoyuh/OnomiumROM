# OnomiumROM

Extremely minimal, smooth, maintainable Android 11 (AOSP) ROM for Redmi Note 8/8T (`ginkgo`/`willow`, trinket/sm6125).

## Principles
- **No bloat, no GApps**.
- **Fast but safe** - performance profile stays within known-stable hardware limits.
- **Stable by default** - balanced profile is default.
- **Battery-aware** - dedicated battery profile.

## Profiles

| Profile | Goal | Default |
|---|---|---|
| `performance` | Max usable speed, low latency, aggressive but safe schedutil/input boost | - |
| `balanced` | Extremely stable daily driver, smooth, conservative tuning | yes |
| `battery` | Strong battery saving, capped freqs/boosts, more aggressive VM/I/O power saving | - |

Runtime switch: `setprop persist.onomium.profile performance|balanced|battery`

## Repo layout
- `manifest/` - AOSP 11 manifest/local manifest template
- `vendor/onomium/` - ROM product makefiles, init hook, profile applier
- `profiles/` - source-of-truth profile configs
- `scripts/` - setup/build helpers
- `docs/` - build plan and notes
- `.github/workflows/` - validation CI (full ROM build not on GitHub-hosted runners)

## Status
Bootstrap/scaffolding stage. Next: wire real device/vendor trees for willow, create `onomium_willow` product, and do first local build.
