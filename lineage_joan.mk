#
# Copyright (C) 2018-2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_n_mr1.mk)

# Malloc
PRODUCT_DISABLE_SCUDO := true

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/non_ab_device.mk)

# Inherit from joan device
$(call inherit-product, device/lge/joan/device.mk)

# include private signing keys
-include vendor/niigo-priv/keys/keys.mk

# always append time of day
LINEAGE_VERSION_APPEND_TIME_OF_DAY := true

# excludes
TARGET_EXCLUDE_ADB_ROOT := true
TARGET_EXCLUDE_LOS_EXTRA_CLI_UTILS := true

# Device identifiers
PRODUCT_DEVICE := joan
PRODUCT_NAME := lineage_joan
PRODUCT_BRAND := lge
PRODUCT_MODEL := joan
PRODUCT_MANUFACTURER := LGE
PRODUCT_RELEASE_NAME := V30

PRODUCT_GMS_CLIENTID_BASE := android-om-lg

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="joan_global_com-user 8.0.0 OPR1.170623.026 181381736b4e9 release-keys" \
    BuildFingerprint="lge/joan_global_com/joan:8.0.0/OPR1.170623.026/181381736b4e9:user/release-keys" \
    BuildFlavor="joan_global_com-user" \
    DeviceName="joan" \
    DeviceProduct="joan_global_com" \
    SystemDevice="joan" \
    SystemName="joan"

PRODUCT_SYSTEM_PROPERTY_BLACKLIST += ro.product.model ro.vendor.product.model ro.product.system.model
