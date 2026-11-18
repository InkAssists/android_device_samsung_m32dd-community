#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/samsung/m32dd/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_m32dd
PRODUCT_DEVICE := m32dd
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M325F
PRODUCT_SHIPPING_API_LEVEL := 30

# OTA-Cross-Flash-Schutz (PLAN-M325F-DUAL-BUILD, Stufe 7)
TARGET_OTA_ASSERT_DEVICE := m32dd,m32

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_BUILD_DESCRIPTION := m32dd-user 13 TP1A.220624.014 M325FXXSDDYE3 release-keys

PRODUCT_PROPERTY_OVERRIDES += \
    ro.product.device=m32dd

BUILD_FINGERPRINT := samsung/m32dd/m32:13/TP1A.220624.014/M325FXXSDDYE3:user/release-keys
