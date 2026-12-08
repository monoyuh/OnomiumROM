# OnomiumROM

Extremely minimal, smooth, maintainable Android 11 (AOSP / LineageOS 18.1) ROM
for Redmi Note 8/8T (`ginkgo` / `willow`, trinket / sm6125).

**No bloat, no GApps.** Fast but safe, stable by default, battery-aware.
Profile switch: `setprop persist.onomium.profile performance|balanced|battery`.

This repo is the **umbrella / project hub** — the code lives in focused repos below.

## Repositories

| Repo | What |
|------|------|
| [`onomium-manifest`](https://github.com/monoyuh/onomium-manifest) | Repo manifests (start here: `ginkgo.xml`) |
| [`android_device_xiaomi_ginkgo`](https://github.com/monoyuh/android_device_xiaomi_ginkgo) | Device tree (ginkgo) |
| [`android_device_xiaomi_sm6125-common`](https://github.com/monoyuh/android_device_xiaomi_sm6125-common) | Common device tree (sm6125) |
| [`android_vendor_xiaomi`](https://github.com/monoyuh/android_vendor_xiaomi) | Vendor makefiles (blobs excluded) |
| [`OnomiumNEXT`](https://github.com/monoyuh/OnomiumNEXT) | Kernel (Clang LTO O3, ginkgo/trinket) |
| [`onomium-vendor`](https://github.com/monoyuh/onomium-vendor) | Product makefiles, init hooks, overlays |
| [`onomium-profiles`](https://github.com/monoyuh/onomium-profiles) | performance / balanced / battery configs |
| [`onomium-build-scripts`](https://github.com/monoyuh/onomium-build-scripts) | Local build / setup / patch helpers |
| [`onomium-patches`](https://github.com/monoyuh/onomium-patches) | Source-tree patches (e.g. BT stack include) |
| [`onomium-dtbo`](https://github.com/monoyuh/onomium-dtbo) | DTBO tooling + 73 Hz notes |
| [`onomium-ci`](https://github.com/monoyuh/onomium-ci) | GitHub Actions (self-hosted build + validation) |
| [`onomium-docs`](https://github.com/monoyuh/onomium-docs) | Build plan / notes |

## Build (quick)
```sh
repo init -u https://github.com/LineageOS/android -b lineage-18.1
mkdir -p .repo/local_manifests
# grab ginkgo.xml from onomium-manifest, then:
repo sync -j8 --force-sync
# extract blobs, then:
source build/envsetup.sh && breakfast ginkgo && mka bacon -j8
```
