#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit from caihong device
$(call inherit-product, device/oneplus/caihong/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)

PRODUCT_NAME := lineage_caihong
PRODUCT_DEVICE := caihong
PRODUCT_MANUFACTURER := OnePlus
PRODUCT_BRAND := OnePlus
PRODUCT_MODEL := OPD2403

# OEM identity used by system-side product variables and build fingerprints.
PRODUCT_SYSTEM_BRAND := OnePlus
PRODUCT_SYSTEM_NAME := OPD2403
PRODUCT_SYSTEM_DEVICE := OP5DAAL1

PRODUCT_CHARACTERISTICS := nosdcard,tablet

PRODUCT_GMS_CLIENTID_BASE := android-oneplus

PRODUCT_RELEASE_CONFIG_MAPS += \
    $(LOCAL_PATH)/release/release_config_map.textproto

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="qssi_64-$(TARGET_BUILD_VARIANT) $(PLATFORM_VERSION) $(BUILD_ID) $${BUILD_NUMBER} release-keys" \
    BuildFingerprint=OnePlus/$(PRODUCT_SYSTEM_NAME)/$(PRODUCT_SYSTEM_DEVICE):$(PLATFORM_VERSION)/$(BUILD_ID)/$${BUILD_NUMBER}:$(TARGET_BUILD_VARIANT)/release-keys \
    DeviceName=OP5DAAL1 \
    DeviceProduct=OPD2403 \
    SystemDevice=OP5DAAL1 \
    SystemName=OPD2403
