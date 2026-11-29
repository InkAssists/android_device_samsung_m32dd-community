#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# India sidetone trial: this copy must precede the common copy (first wins).
PRODUCT_COPY_FILES += \
    device/samsung/m32dd/configs/audio/audio_device.xml:$(TARGET_COPY_OUT_VENDOR)/etc/audio_device.xml

# Inherit common makefile
$(call inherit-product, device/samsung/mt6768-common/common.mk)

# Inherit 4gb dalvik vm
$(call inherit-product, frameworks/native/build/phone-xhdpi-4096-dalvik-heap.mk)

DEVICE_PATH := device/samsung/m32dd

# Configs (Audio wie m32 - gleiche Hardware). Bewusst KEIN configs/nfc:
# der SM-M325F hat laut Firmware-Diff keinen NFC-Stack (PLAN-M325F-DUAL-BUILD §6)
PRODUCT_COPY_FILES += \
    $(filter-out %:$(TARGET_COPY_OUT_VENDOR)/etc/audio_device.xml,\
        $(call find-copy-subdir-files,*,$(LOCAL_PATH)/configs/audio,$(TARGET_COPY_OUT_VENDOR)/etc))

PRODUCT_ENFORCE_RRO_TARGETS := *

# Power-Profil RRO mit 6000 mAh (SM-M325F). FrameworksResOverlayCommon ist
# fuer m32dd per Gate in mt6768-common/common.mk ausgeschlossen (Stufe 5).
PRODUCT_PACKAGES += \
    FrameworksResOverlayM32dd

# Power
TARGET_TAP_TO_WAKE_NODE := /sys/touchpanel/double_tap
$(call soong_config_set,mediatek_power,double_tap_to_wake_node,$(TARGET_TAP_TO_WAKE_NODE))

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += $(DEVICE_PATH)

PRODUCT_OTA_ENFORCE_VINTF_KERNEL_REQUIREMENTS := false

# AAPT Configuration for high-density assets
PRODUCT_AAPT_CONFIG := normal hdpi xhdpi xxhdpi xxxhdpi
PRODUCT_AAPT_PREF_CONFIG := xxhdpi
TARGET_SCREEN_DENSITY := 420

# Inherit the proprietary files.
# Der India-Baum liefert nur noch das Delta (10 Dateien, siehe m32dd-vendor.mk);
# alles andere kommt aus dem EU-Satz und mt6768-common - per SHA-256 geprueft
# identisch. Ein zweiter Modul-Satz fuehrte zu Partitionskonflikten (libmnl).
$(call inherit-product, vendor/samsung/m32/m32-vendor.mk)
$(call inherit-product, vendor/samsung/m32dd/m32dd-vendor.mk)
