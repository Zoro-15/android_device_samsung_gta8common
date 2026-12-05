#
# SPDX-FileCopyrightText: 2026 The LineageOS Project
# SPDX-FileCopyrightText: 2026 The Clover Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from gta8 device
$(call inherit-product, device/samsung/gta8/device.mk)

# Inherit some common Clover stuff
$(call inherit-product, vendor/clover/config/common_full_tablet.mk)

PRODUCT_DEVICE := gta8
PRODUCT_NAME := clover_gta8
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-X205
PRODUCT_MANUFACTURER := samsung

TARGET_OTA_ASSERT_DEVICE := gta8,gta8tur,gta8wifi

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

# Set Clover build device identifier if not already defined
CLOVER_BUILD ?= gta8
CLOVER_BUILDTYPE ?= UNOFFICIAL
CLOVER_MAINTAINER ?= Zoro-15

TARGET_ENABLE_BLUR := false

# Debloat non-essential packages
PRODUCT_PACKAGES_REMOVE += \
    LiveWallpapersPicker \
    BookmarkProvider \
    DeviceAsWebcam \
    PhotoTable \
    BasicDreams
