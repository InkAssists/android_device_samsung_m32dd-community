#
# Copyright (C) 2024 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Dieser Tree wird NICHT als BoardConfig verwendet.
#
# AOSP/Lineage sucht das BoardConfig ausschliesslich ueber PRODUCT_DEVICE
# (build/make/core/board_config.mk: find -path '*/$(TARGET_DEVICE)/BoardConfig.mk').
# Fuer lineage_m32dd ist PRODUCT_DEVICE := m32, also gilt
# device/samsung/m32/BoardConfig.mk - dort werden dtbo und Vendor-Blobs
# ueber TARGET_PRODUCT auf diese SKU umgeschaltet.
#
# Wenn dieses File greift, wurde PRODUCT_DEVICE wieder auf eine erfundene
# Kennung gesetzt. Dann soll der Build sofort und laut abbrechen, statt ein
# uninstallierbares OTA zu produzieren (E3004-Fiasko vom 17.11.2026).
$(error device/samsung/m32dd/BoardConfig.mk darf nicht aktiv sein: PRODUCT_DEVICE ist "$(TARGET_DEVICE)". Bei lineage_m32dd muss PRODUCT_DEVICE := m32 sein; SKU-Unterschiede laufen ueber TARGET_PRODUCT/TARGET_SAMSUNG_SKU)
