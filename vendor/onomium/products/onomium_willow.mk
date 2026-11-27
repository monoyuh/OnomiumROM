# OnomiumROM - pure AOSP 11, minimal, fast. No GApps, no bloat.
# Target: Redmi Note 8T (willow) / ginkgo unified bringup

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Device bringup (ArrowOS-Devices ginkgo/willow unified tree)
$(call inherit-product, device/xiaomi/ginkgo/device.mk)

# Onomium vendor layer (profiles, props, no GMS)
$(call inherit-product, vendor/onomium/config/onomium.mk)

PRODUCT_NAME := onomium_willow
PRODUCT_DEVICE := ginkgo
PRODUCT_BRAND := Xiaomi
PRODUCT_MODEL := Redmi Note 8T
PRODUCT_MANUFACTURER := Xiaomi

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi
TARGET_VENDOR := xiaomi

# Minimal package set override
PRODUCT_PACKAGES += \
    Settings \
    SystemUI \
    Launcher3QuickStep \
    Phone \
    Messaging \
    Contacts \
    DeskClock \
    DocumentsUI \
    Browser2

# Explicitly avoid GApps
WITH_GMS := false
WITH_GAPPS := false
