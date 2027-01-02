#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/samsung/a32/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Boot animation
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080

# Face unlock
TARGET_FACE_UNLOCK_SUPPORTED := true

PRODUCT_NAME := lineage_a32
PRODUCT_DEVICE := a32
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A325F
PRODUCT_SHIPPING_API_LEVEL := 30

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.device=a32

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="a32xx-user 13 TP1A.220624.014 A325FXXSCDYB2 release-keys" \
    BuildFingerprint=samsung/a32xx/a32:13/TP1A.220624.014/A325FXXSCDYB2:user/release-keys

