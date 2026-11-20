#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# SKU-Kennung fuer die Common-Gates (mt6768-common/sku.mk). Muss VOR den
# inherit-Zeilen stehen, weil common.mk sie beim Einbinden bereits liest.
# WICHTIG: TARGET_SAMSUNG_SKU ist nur eine Build-Variable. Die Gerätekennung
# bleibt PRODUCT_DEVICE := m32, weil beide SKUs am Gerät ro.product.device=m32
# melden. Die SKU darf nur in Produktname, Modell, Fingerprint, Blobs, dtbo
# und Overlays sichtbar werden - nie in einer Geräte-ID.
TARGET_SAMSUNG_SKU := m32dd

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit from device makefile.
$(call inherit-product, device/samsung/m32dd/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_m32dd
PRODUCT_DEVICE := m32
PRODUCT_MANUFACTURER := samsung
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-M325F
PRODUCT_SHIPPING_API_LEVEL := 30

# Assert folgt der echten Gerätekennung: beide SKUs melden ro.product.device=m32.
# Der SKU-Cross-Flash-Schutz laeuft separat ueber den Bootloader-String
# (mt6768-common/releasetools.py -> FullOTA_Assertions).
TARGET_OTA_ASSERT_DEVICE := m32

PRODUCT_GMS_CLIENTID_BASE := android-samsung-ss

PRODUCT_BUILD_DESCRIPTION := m32dd-user 13 TP1A.220624.014 M325FXXSDDYE3 release-keys

# Kein ro.product.device-Override: der Wert entsteht aus PRODUCT_DEVICE.
# Ein Override erzeugt eine zweite Wahrheit neben ro.product.vendor.device
# und verwirrt die OTA-Aufloesung (Signatur des alten m32f-Fehlers).

BUILD_FINGERPRINT := samsung/m32dd/m32:13/TP1A.220624.014/M325FXXSDDYE3:user/release-keys
