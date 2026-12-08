# OnomiumROM

Extremely minimal, smooth, maintainable Android 11 (AOSP / LineageOS 18.1) ROM for
Redmi Note 8/8T (`ginkgo` / `willow`, trinket / sm6125).

No bloat, no GApps. Fast but safe, stable by default, battery-aware.
Profile switch: `setprop persist.onomium.profile performance|balanced|battery`.

This repo is the **umbrella / project hub**. Code lives in focused repos below.
`(planned)` = scaffolded with intent, not implemented yet.

## Core / meta
- [`onomium-manifest`](https://github.com/monoyuh/onomium-manifest) — repo manifests (start: `ginkgo.xml`)
- [`onomium-ci`](https://github.com/monoyuh/onomium-ci) — GitHub Actions (self-hosted build + validation)
- [`onomium-docs`](https://github.com/monoyuh/onomium-docs) — build plan / notes
- [`onomium-wiki`](https://github.com/monoyuh/onomium-wiki) — user & dev docs *(planned)*

## Device & vendor
- [`android_device_xiaomi_ginkgo`](https://github.com/monoyuh/android_device_xiaomi_ginkgo) — device tree (ginkgo)
- [`android_device_xiaomi_sm6125-common`](https://github.com/monoyuh/android_device_xiaomi_sm6125-common) — common tree (sm6125)
- [`android_device_xiaomi_willow`](https://github.com/monoyuh/android_device_xiaomi_willow) — device tree (willow) *(planned)*
- [`android_device_xiaomi_trinket-common`](https://github.com/monoyuh/android_device_xiaomi_trinket-common) — trinket common *(planned)*
- [`android_vendor_xiaomi`](https://github.com/monoyuh/android_vendor_xiaomi) — vendor makefiles (blobs excluded)
- [`android_vendor_xiaomi_willow`](https://github.com/monoyuh/android_vendor_xiaomi_willow) — willow vendor makefiles *(planned)*
- [`android_vendor_xiaomi_firmware`](https://github.com/monoyuh/android_vendor_xiaomi_firmware) — firmware makefiles *(planned)*
- [`onomium-sepolicy-ginkgo`](https://github.com/monoyuh/onomium-sepolicy-ginkgo) — ginkgo sepolicy
- [`onomium-sepolicy-sm6125`](https://github.com/monoyuh/onomium-sepolicy-sm6125) — sm6125 sepolicy

## Kernel
- [`OnomiumNEXT`](https://github.com/monoyuh/OnomiumNEXT) — kernel (Clang LTO O3)
- [`OnomiumNEXT-anykernel`](https://github.com/monoyuh/OnomiumNEXT-anykernel) — flashable ZIP packaging
- [`android_kernel_xiaomi_sm6125-modules`](https://github.com/monoyuh/android_kernel_xiaomi_sm6125-modules) — out-of-tree modules *(planned)*
- [`android_kernel_xiaomi_sm6125-devicetrees`](https://github.com/monoyuh/android_kernel_xiaomi_sm6125-devicetrees) — DTB/DTBO sources *(planned)*

## Product / config
- [`onomium-vendor`](https://github.com/monoyuh/onomium-vendor) — product makefiles, init, overlay
- [`onomium-profiles`](https://github.com/monoyuh/onomium-profiles) — performance/balanced/battery configs
- [`onomium-overlay`](https://github.com/monoyuh/onomium-overlay) — RRO overlays
- [`android_packages_apps_OnomiumSettings`](https://github.com/monoyuh/android_packages_apps_OnomiumSettings) — Settings/tweaks app *(planned)*
- [`android_packages_apps_OnomiumUpdater`](https://github.com/monoyuh/android_packages_apps_OnomiumUpdater) — in-app updater *(planned)*

## Build / tooling
- [`onomium-build-scripts`](https://github.com/monoyuh/onomium-build-scripts) — build/setup helpers
- [`onomium-patches`](https://github.com/monoyuh/onomium-patches) — source-tree patches (e.g. BT include)
- [`onomium-docker`](https://github.com/monoyuh/onomium-docker) — reproducible build env
- [`onomium-blob-extractor`](https://github.com/monoyuh/onomium-blob-extractor) — blob/vendor fix helpers
- [`onomium-flash-tools`](https://github.com/monoyuh/onomium-flash-tools) — backup + fastboot helpers
- [`onomium-releaser`](https://github.com/monoyuh/onomium-releaser) — publish builds to Releases
- [`onomium-benchmarks`](https://github.com/monoyuh/onomium-benchmarks) — cold-start timings
- [`onomium-ota`](https://github.com/monoyuh/onomium-ota) — OTA metadata/tooling *(planned)*

## Assets & extras
- [`onomium-bootanimation`](https://github.com/monoyuh/onomium-bootanimation) — boot animation (stored PNG)
- [`onomium-dtbo`](https://github.com/monoyuh/onomium-dtbo) — DTBO tooling + 73 Hz notes
- [`onomium-branding`](https://github.com/monoyuh/onomium-branding) — logos / brand assets *(planned)*
- [`onomium-wallpapers`](https://github.com/monoyuh/onomium-wallpapers) — wallpapers *(planned)*
- [`onomium-fonts`](https://github.com/monoyuh/onomium-fonts) — fonts *(planned)*
- [`onomium-recovery`](https://github.com/monoyuh/onomium-recovery) — recovery device tree *(planned)*
- [`onomium-changelog`](https://github.com/monoyuh/onomium-changelog) — release notes *(planned)*
- [`onomium-website`](https://github.com/monoyuh/onomium-website) — project site *(planned)*

## Other projects
- [`duskfox`](https://github.com/monoyuh/duskfox) — speed-tuned Firefox 140 ESR fork
- [`monara-linux`](https://github.com/monoyuh/monara-linux) — minimal custom Linux distro

## Build (quick)
```sh
repo init -u https://github.com/LineageOS/android -b lineage-18.1
mkdir -p .repo/local_manifests   # copy ginkgo.xml from onomium-manifest here
repo sync -j8 --force-sync
source build/envsetup.sh && breakfast ginkgo && mka bacon -j8
```

## Reference forks
See [FORKS.md](FORKS.md) — curated index of ginkgo/SM6125 kernels, device trees, vendor trees and LineageOS core components used as diff references.
