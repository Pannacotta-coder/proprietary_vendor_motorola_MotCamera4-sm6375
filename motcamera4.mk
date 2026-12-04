#
# SPDX-FileCopyrightText: The Android Open Source Project
# SPDX-License-Identifier: Apache-2.0
#

# SOONG NAMESPACES
PRODUCT_SOONG_NAMESPACES += \
    vendor/motorola/MotCamera4-sm6375

# Moto Signature App
$(call inherit-product, vendor/motorola/MotoSignatureApp/motosignatureapp.mk)

# Motorola Settings Provider
$(call inherit-product, vendor/motorola/MotorolaSettingsProvider/motorolasettingsprovider.mk)

# Moto Camera 3 AI
$(call inherit-product, vendor/motorola/MotCamera3AI-sm6375/motcamera3ai.mk)

# Moto Camera 4 sm6375
# Devices: bangkk, corfur, cypfq, cypfr, denver, fogo, fogos, ibiza, malmo, miami, milanf, penang, pnangn, rhodec, rhodei, rhodep.

TARGET_USES_MOTCAMERA4 := true

# Version: 9.0.12.74
ifneq (,$(filter %ibiza, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/ibiza/ibiza.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.18.73
ifneq (,$(filter %denver, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/denver/denver.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.25.59
ifneq (,$(filter %cypfq, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/cypfq/cypfq.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.25.59
ifneq (,$(filter %corfur, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/corfur/corfur.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.55.31
ifneq (,$(filter %cypfr, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/cypfr/cypfr.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.68.55
ifneq (,$(filter %milanf, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/milanf/milanf.mk
$(call inherit-product, vendor/motorola/MotoPhotoEditor/motophotoeditor.mk)
endif

# Version: 9.0.68.55
ifneq (,$(filter %rhodec %rhodei, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/rhodec/rhodec.mk
endif

# Version: 9.0.68.55
ifneq (,$(filter %rhodep, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/rhodep/rhodep.mk
endif

# Version: 9.1.0.99
ifneq (,$(filter %miami, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/miami/miami.mk
endif

# Version: 9.1.1.1
ifneq (,$(filter %pnangn, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/pnangn/pnangn.mk
endif

# Version: 9.1.1.41
ifneq (,$(filter %penang, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/penang/penang.mk
endif

# Version: 9.1.1.44
ifneq (,$(filter %bangkk, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/bangkk/bangkk.mk
endif

# Version: 9.1.27.59
ifneq (,$(filter %malmo, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/malmo/malmo.mk
endif

# Version: 9.1.30.52
ifneq (,$(filter %fogo, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/fogo/fogo.mk
endif

# Version: 9.1.30.65
ifneq (,$(filter %fogos, $(TARGET_MOTCAMERA4)))
include vendor/motorola/MotCamera4-sm6375/fogos/fogos.mk
endif

# Moto Camera Common
$(call inherit-product, vendor/motorola/MotCamera-common/common.mk)
