#
# Copyright (C) 2023 Paranoid Android
#
# SPDX-License-Identifier: Apache-2.0
#

CAMERA_PATH := vendor/xiaomi/camera

CAMERA_PACKAGE_NAME := com.android.camera

# Overlays
PRODUCT_PACKAGES += \
    MiuiCameraOverlayLeicaed

# Permissions
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/configs/permissions/default-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/default-permissions/default-permissions-miuicamera.xml \
    $(CAMERA_PATH)/configs/permissions/miuicamera-hiddenapi-package-whitelist.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/sysconfig/miuicamera-hiddenapi-package-whitelist.xml \
    $(CAMERA_PATH)/configs/permissions/privapp-permissions-miuicamera.xml:$(TARGET_COPY_OUT_SYSTEM)/etc/permissions/privapp-permissions-miuicamera.xml

# Properties
TARGET_SYSTEM_PROP += $(CAMERA_PATH)/configs/properties/system.prop
PRODUCT_COPY_FILES += \
    $(CAMERA_PATH)/configs/properties/system_camera_fuxi.prop:$(TARGET_COPY_OUT_SYSTEM)/etc/build_camera_fuxi.prop \
    $(CAMERA_PATH)/configs/properties/system_camera_ishtar.prop:$(TARGET_COPY_OUT_SYSTEM)/etc/build_camera_ishtar.prop \
    $(CAMERA_PATH)/configs/properties/system_camera_nuwa.prop:$(TARGET_COPY_OUT_SYSTEM)/etc/build_camera_nuwa.prop

# Sepolicy
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(CAMERA_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(CAMERA_PATH)/sepolicy/vendor
BOARD_SEPOLICY_M4DEFS += target_has_miuicamera=true

$(call inherit-product, vendor/xiaomi/camera/camera-vendor.mk)
