#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit common tree
include device/samsung/mt6768-common/BoardConfigCommon.mk

DEVICE_PATH := device/samsung/m32dd

# dtbo: SKU-exaktes Stock-Prebuilt aus M325FXXSDDYE3 (Include-then-Override
# nach Common-BoardConfig, PLAN-M325F-DUAL-BUILD §4/§5 Stufe 4)
BOARD_PREBUILT_DTBOIMAGE := $(DEVICE_PATH)/prebuilts/dtbo.img

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Bootanimation
TARGET_BOOT_ANIMATION_RES := 1080
TARGET_SCREEN_HEIGHT := 2400
TARGET_SCREEN_WIDTH := 1080
TARGET_RECOVERY_DENSITY := xxhdpi

# Inherit the proprietary files
include vendor/samsung/m32dd/BoardConfigVendor.mk
