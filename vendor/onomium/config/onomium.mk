# OnomiumROM - minimal AOSP 11 product configuration
# No GApps, no SetupWizard, no bloat.

PRODUCT_BRAND := Onomium
PRODUCT_MODEL := OnomiumROM
PRODUCT_MANUFACTURER := Xiaomi

# Minimal core apps only; avoid inheriting GMS/partner bundles.
# Inherit from AOSP base product in device makefile, then include this.

# Profiles: balanced default
ONOMIUM_PROFILE_DEFAULT ?= balanced
PRODUCT_PRODUCT_PROPERTIES += \
    persist.onomium.profile=$(ONOMIUM_PROFILE_DEFAULT) \
    ro.onomium.version=0.1 \
    ro.onomium.android=11

# Smoothness/perf-leaning defaults (safe)
PRODUCT_PRODUCT_PROPERTIES += \
    debug.sf.latch_unsignaled=1 \
    debug.hwui.renderer=skiagl \
    ro.surface_flinger.max_frame_buffer_acquired_buffers=3 \
    persist.sys.scrollingcache=2

# Keep dexopt lean and fast
PRODUCT_DEXPREOPT_SPEED_APPS += SystemUI

# Copy profile configs and init hook
PRODUCT_COPY_FILES += \
    vendor/onomium/profiles/performance.conf:$(TARGET_COPY_OUT_PRODUCT)/etc/onomium/profiles/performance.conf \
    vendor/onomium/profiles/balanced.conf:$(TARGET_COPY_OUT_PRODUCT)/etc/onomium/profiles/balanced.conf \
    vendor/onomium/profiles/battery.conf:$(TARGET_COPY_OUT_PRODUCT)/etc/onomium/profiles/battery.conf \
    vendor/onomium/init/init.onomium.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.onomium.rc \
    vendor/onomium/tools/onomium-apply-profile:$(TARGET_COPY_OUT_VENDOR)/bin/onomium-apply-profile

# No GApps
WITH_GMS := false
TARGET_UNOFFICIAL_BUILD_ID := Onomium
