DEVICE_PATH := device/lenovo/TB310XU

# For building with minimal manifest
ALLOW_MISSING_DEPENDENCIES := true

# Architecture
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := cortex-a55

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := cortex-a55

# Platform
TARGET_BOARD_PLATFORM := mt6768
TARGET_BOOTLOADER_BOARD_NAME := t6100a_lte
TARGET_NO_BOOTLOADER := true

# A/B and Recovery-as-Boot
AB_OTA_UPDATER := true
AB_OTA_PARTITIONS += \
    boot \
    product \
    system \
    vendor

BOARD_USES_RECOVERY_AS_BOOT := true
TARGET_NO_RECOVERY := true
BOARD_BUILD_SYSTEM_ROOT_IMAGE := false
TW_NO_FASTBOOT_BOOT := true

# Kernel & Boot Image (header v2)
TARGET_PREBUILT_KERNEL := $(DEVICE_PATH)/prebuilt/Image.gz
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt/dtb
BOARD_INCLUDE_DTB_IN_BOOTIMG := true

BOARD_BOOT_HEADER_VERSION := 2
BOARD_KERNEL_BASE := 0x40000000
BOARD_KERNEL_OFFSET := 0x00080000
BOARD_RAMDISK_OFFSET := 0x07c80000
BOARD_KERNEL_TAGS_OFFSET := 0x0bc80000
BOARD_DTB_OFFSET := 0x0bc80000
BOARD_KERNEL_PAGESIZE := 2048
BOARD_KERNEL_CMDLINE := bootopt=64S3,32N2,64N2

BOARD_MKBOOTIMG_ARGS += --kernel_offset $(BOARD_KERNEL_OFFSET)
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --dtb_offset $(BOARD_DTB_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

# Partitions
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 33554432

# Dynamic Partitions
BOARD_SUPER_PARTITION_SIZE := 8589934592
BOARD_SUPER_PARTITION_GROUPS := main
BOARD_MAIN_SIZE := 8587837440
BOARD_MAIN_PARTITION_LIST := system vendor product

BOARD_USES_METADATA_PARTITION := true
BOARD_ROOT_EXTRA_FOLDERS += metadata lenovocust

# File systems
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_PRODUCTIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_COPY_OUT_VENDOR := vendor
TARGET_COPY_OUT_PRODUCT := product

# AVB
BOARD_AVB_ENABLE := true
BOARD_AVB_MAKE_VBMETA_IMAGE_ARGS += --flags 3
BOARD_AVB_BOOT_KEY_PATH := external/avb/test/data/testkey_rsa2048.pem
BOARD_AVB_BOOT_ALGORITHM := SHA256_RSA2048
BOARD_AVB_BOOT_ROLLBACK_INDEX := 0
BOARD_AVB_BOOT_ROLLBACK_INDEX_LOCATION := 3

# Assert
TARGET_OTA_ASSERT_DEVICE := TB310XU,TB310XU_EEA

# Display & TWRP UI
TW_THEME := portrait_hdpi
TARGET_SCREEN_WIDTH := 800
TARGET_SCREEN_HEIGHT := 1340
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_DEFAULT_BRIGHTNESS := 128
TW_NO_SCREEN_BLANK := false
TW_INPUT_BLACKLIST := "hbtp_vm"

# Encryption (FBE v2 + Metadata)
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
TW_INCLUDE_FBE_METADATA_DECRYPT := true
BOARD_USES_METADATA_PARTITION := true
TW_USE_FSCRYPT_POLICY := 2

# Bypass Keymaster patch-level / OS version mismatch across Android 12 vendor & Android 13 system
PLATFORM_VERSION := 99
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)
PLATFORM_SECURITY_PATCH := 2099-12-31
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)

# TWRP Features
TW_EXCLUDE_DEFAULT_USB_INIT := true
TW_EXCLUDE_NANO := true
TW_EXCLUDE_BASH := true
TW_EXCLUDE_TZDATA := true
TW_EXCLUDE_LIBXML2 := true
TW_INCLUDE_FASTBOOTD := true
TW_INCLUDE_RESETPROP := true
TW_INCLUDE_LIBRESETPROP := true
TW_INCLUDE_LPTOOLS := true
TW_USE_TOOLBOX := true
TW_DEFAULT_LANGUAGE := en
TW_EXCLUDE_APEX := true
TARGET_USE_CUSTOM_LUN_FILE_PATH := "/config/usb_gadget/g1/functions/mass_storage.usb0/lun.%d/file"

# Keep only English, French, German, Polish, and Romanian in TWRP, and trim unused files to stay within 32 MiB boot.img with Beanpod TAs + update_engine_sideload
BOARD_RECOVERY_IMAGE_PREPARE = \
    rm -f $(TARGET_RECOVERY_ROOT_OUT)/first_stage_ramdisk/system/bin/e2fsck \
          $(TARGET_RECOVERY_ROOT_OUT)/system/bin/magiskboot \
          $(TARGET_RECOVERY_ROOT_OUT)/system/bin/keystore_cli_v2 \
          $(TARGET_RECOVERY_ROOT_OUT)/system/bin/bc \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libxml2.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libclang_rt.ubsan_standalone-aarch64-android.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libsoftkeymasterdevice.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.system.wifi.keystore@1.0.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.hardware.vibrator*.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libservices.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/android.frameworks.stats-V1-ndk_platform.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libnetd_client.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libcppbor.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libext2_profile.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libutilscallstack.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libgatekeeper.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libnos_transport.so \
          $(TARGET_RECOVERY_ROOT_OUT)/system/lib64/libhidltransport.so \
          $(TARGET_RECOVERY_ROOT_OUT)/res/images/loop*.png && \
    for f in libcppbor_external.so libcppcose_rkp.so libkeymaster4_1support.so libkeymaster4support.so \
             libkeymaster_messages.so libkeymaster_portable.so libpuresoftkeymasterdevice.so libsoft_attestation_cert.so; do \
        ln -sf /system/lib64/$$f $(TARGET_RECOVERY_ROOT_OUT)/vendor/lib64/$$f; \
    done && \
    find $(TARGET_RECOVERY_ROOT_OUT)/twres/languages/ -type f -name '*.xml' \
        ! -name 'en.xml' ! -name 'fr.xml' ! -name 'de.xml' ! -name 'pl.xml' ! -name 'ro.xml' -delete && \
    (cd $(TARGET_RECOVERY_ROOT_OUT) && find . | sed "s/.\///" | sed "/lib\/modules\//d" > ramdisk-files.txt && \
    find -type f | sed "s/.\/ramdisk-files.sha256sum//" | sed "/lib\/modules/d" | sed "/prop.default/d" | xargs sha256sum > ramdisk-files.sha256sum)

