#
# Copyright (C) 2018-2021 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from RMX2061 device
$(call inherit-product, device/realme/RMX2061/device.mk)

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

ifeq ($(TARGET_INCLUDE_OPLUS_CAMERA),true)
PRODUCT_NO_CAMERA := true
endif
ifeq ($(strip $(LINEAGE_BUILD)),)
    LINEAGE_BUILD := RMX2061
endif
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier
PRODUCT_NAME := lunaris_RMX2061
PRODUCT_DEVICE := RMX2061
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 6 Pro
PRODUCT_MANUFACTURER := realme

PRODUCT_SYSTEM_NAME := RMX2061
PRODUCT_SYSTEM_DEVICE := RMX2061

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="RMX2061-user 11 RKQ1.201112.002 1649930822295 release-keys" \
    BuildFingerprint=realme/RMX2061/RMX2061L1:11/RKQ1.201112.002/1649930822295:user/release-keys \
    DeviceName=RMX2061 \
    DeviceProduct=RMX2061 \
    SystemDevice=RMX2061 \
    SystemName=RMX2061

# Lunaris AOSP
TARGET_ENABLE_FP_OVERRIDE := false
WITH_GMS := true
TARGET_SUPPORTED_REFRESH_RATES := 60,90

# ROM-specific resource overlays.
DEVICE_PACKAGE_OVERLAYS += device/realme/RMX2061/overlay-lineage
DEVICE_PACKAGE_OVERLAYS += device/realme/RMX2061/overlay-lunaris
