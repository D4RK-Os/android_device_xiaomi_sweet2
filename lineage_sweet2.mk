#
# Copyright (C) 2021-2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Product overlays take precedence over the inherited common product overlay.
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay-product
ifneq ($(WITH_GMS),true)
PRODUCT_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay-vanilla
endif

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device.
$(call inherit-product, $(LOCAL_PATH)/device.mk)

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_BRAND := Redmi
PRODUCT_DEVICE := sweet2
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := Redmi Note 12 Pro 4G
PRODUCT_NAME := lineage_sweet2
PRODUCT_SYSTEM_DEVICE := sweet2
PRODUCT_SYSTEM_NAME := sweet_global2

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# Check the built kernel against the shipping FCM in OTA validation.
PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := true

# The Google APKs in system_ext need their permissions on the same partition.
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/configs/permissions/privapp-permissions-sweet2-google.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/privapp-permissions-sweet2-google.xml

# Opt in to authenticated early-boot ADB with the test host's public key.
ifeq ($(TARGET_BUILD_VARIANT),userdebug)
ifneq ($(strip $(D4RK_SWEET2_ADB_KEY)),)
PRODUCT_ADB_KEYS := $(strip $(D4RK_SWEET2_ADB_KEY))
PRODUCT_SYSTEM_PROPERTIES += ro.adb.secure=1
PRODUCT_PACKAGES_DEBUG += logpersist.start
PRODUCT_COPY_FILES += \
    $(LOCAL_PATH)/rootdir/etc/init.sweet2.boot-debug.rc:$(TARGET_COPY_OUT_SYSTEM)/etc/init/init.sweet2.boot-debug.rc
endif
endif

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="sweet_global2-user 13 TKQ1.221114.001 V816.0.13.0.THGMIXM release-keys" \
    BuildFingerprint=Redmi/sweet_global2/sweet:13/TKQ1.221114.001/V816.0.13.0.THGMIXM:user/release-keys \
    DeviceName=$(PRODUCT_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

# Dexopt & watchdog tuning (first boot lebih toleran)
PRODUCT_SYSTEM_DEFAULT_PROPERTIES += \
    dalvik.vm.dex2oat-threads=4 \
    dalvik.vm.boot-dex2oat-threads=4 \
    ro.hw_timeout_multiplier=2
