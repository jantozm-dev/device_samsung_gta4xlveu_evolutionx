#
# Copyright (C) 2026 The LineageOS Project
# Copyright (C) 2026 The EvolutionX Project
#
# SPDX-License-Identifier: Apache-2.0
#

# - Suchen des gemeinsamen Gerätepfads -
DEVICE_PATH := device/samsung/gta4xlveu

# Set LINEAGE_BUILD to the device name for proper version string
LINEAGE_BUILD := gta4xlveu

# *****************************************************************************
#  ARCHITEKTUR & CPU CONFIG
# *****************************************************************************
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 := 
TARGET_CPU_VARIANT := generic
TARGET_CPU_VARIANT_RUNTIME := kryo385

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv8-a
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic
TARGET_2ND_CPU_VARIANT_RUNTIME := kryo385

# *****************************************************************************
#  BOOTLOADER & KERNEL GRUNDLAGEN
# *****************************************************************************
TARGET_BOOTLOADER_BOARD_NAME := atoll
TARGET_NO_BOOTLOADER := true

# Kernel-Konformität (Verwendung deines Prebuilt-Zweigs)
TARGET_HAS_LEGACY_CAMERA_HAL1 := true
BOARD_KERNEL_CMDLINE := console=null androidboot.hardware=qcom androidboot.memcg=1 lpm_levels.sleep_disabled=1 video=vivid-000 loop.max_part=7

# *****************************************************************************
#  PARTITIONS-LAYOUT (DYNAMIC PARTITIONS)
# *****************************************************************************
BOARD_FLASH_BLOCK_SIZE := 131072
BOARD_BOOTIMAGE_PARTITION_SIZE := 67108864
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864
BOARD_DTBOIMG_PARTITION_SIZE := 24117248

# Aktivierung des Dynamic-Partition-Systems (Zwingend für EvolutionX benötigt!)
BOARD_BUILD_SUPER_IMAGE_BY_DEFAULT := true
# NEUER WERT: 6.979.321.856 Bytes (ca. 6,5 GB physische Super-Partition)
BOARD_SUPER_PARTITION_SIZE := 6979321856

# Definition der logischen Gruppen innerhalb von Super
BOARD_SUPER_PARTITION_GROUPS := samsung_dynamic_partitions
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_PARTITION_LIST := system vendor
# NEUER WERT: 6.871.947.673 Bytes (ca. 6,4 GB maximale Gruppengröße)
BOARD_SAMSUNG_DYNAMIC_PARTITIONS_SIZE := 6871947673

# System- & Vendor-Dateisysteme festlegen
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4

TARGET_COPY_OUT_VENDOR := vendor

# Größenbezeichner für die logischen Images festlegen
# System bleibt leer (das fängt das Build-System sauber ab)
BOARD_SYSTEMIMAGE_PARTITION_SIZE :=

# Vendor image - use auto-sizing to avoid size limit errors
# (empty value lets Soong calculate the actual needed size)
BOARD_VENDORIMAGE_PARTITION_SIZE :=

# *****************************************************************************
#  RECOVERY & AB-UPDATE CONFIG (Falls zutreffend)
# *****************************************************************************
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.atoll
TARGET_RECOVERY_PIXEL_FORMAT := RGBX_8888
BOARD_HAS_LARGE_FILESYSTEM := true

# *****************************************************************************
#  PLATTFORM- UND HARDWARE-SPEZIFIKATIONEN
# *****************************************************************************
# Qualcomm Atoll Plattform-Spezifikationen
BOARD_USES_QCOM_HARDWARE := true
TARGET_BOARD_PLATFORM := atoll

# Grafik (Adreno 618)
TARGET_USES_ION := true
TARGET_USES_GRALLOC4 := true
TARGET_USES_HWC2 := true

# Audio
BOARD_USES_ALSA_AUDIO := true

# WLAN & Bluetooth
BOARD_WLAN_DEVICE := qcwcn
BOARD_HAS_QCOM_WLAN := true
WPA_SUPPLICANT_VERSION := VER_0_8_X
BOARD_HOSTAPD_DRIVER := NL80211

# *****************************************************************************
#  VERSTECKTE TREIBER- & TREBLE-FLAGS
# *****************************************************************************
PRODUCT_FULL_TREBLE_OVERRIDE := true
BOARD_VNDK_VERSION := current

# Erlaube das Übersteuern von fehlenden proprietären Hersteller-Schnittstellen
BUILD_BROKEN_DUP_RULES := true
BUILD_BROKEN_ELF_PREBUILT_PRODUCT_COPY_FILES := true

# Erlaube unsaubere Pfade in den proprietären Vendor-Dateien
BUILD_BROKEN_PREBUILT_ELF_FILES := true

# VINTF-Kompatibilitätsprüfung beim Build ignorieren
DISABLE_VINTF_MANIFEST_CHECK := true
CHECK_VINTF_VENDOR := false
