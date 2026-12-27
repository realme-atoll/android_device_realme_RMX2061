#
# Copyright (C) 2021 The Halium Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common LineageOS product configuration when present.
$(call inherit-product-if-exists, vendor/lineage/config/common.mk)

# Inherit from RMX2061 device
$(call inherit-product, device/realme/RMX2061/device.mk)

# Inherit Halium configuration
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/halium.mk)
$(call inherit-product-if-exists, vendor/halium/config/halium.mk)

# Device identifier
PRODUCT_NAME := halium_RMX2061
PRODUCT_DEVICE := RMX2061
PRODUCT_BRAND := realme
PRODUCT_MODEL := realme 6 Pro
PRODUCT_MANUFACTURER := realme

PRODUCT_SYSTEM_NAME := RMX2061
PRODUCT_SYSTEM_DEVICE := RMX2061

PRODUCT_GMS_CLIENTID_BASE := android-realme

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="RMX2061-user 11 RKQ1.201112.002 1649930822295 release-keys"

BUILD_FINGERPRINT := realme/RMX2061/RMX2061L1:11/RKQ1.201112.002/1649930822295:user/release-keys
