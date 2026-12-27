#
# Copyright (C) 2024 The Android Open Source Project
# Copyright (C) 2024 The TWRP Open Source Project
# Copyright (C) 2025-2026 The OrangeFox Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

FDEVICE="d2xks"

fox_get_target_device() {
    local chkdev=$(echo "$BASH_SOURCE" | grep -w "$FDEVICE")
    if [ -n "$chkdev" ]; then
        FOX_BUILD_DEVICE="$FDEVICE"
    else
        chkdev=$(set | grep BASH_ARGV | grep -w "$FDEVICE")
        [ -n "$chkdev" ] && FOX_BUILD_DEVICE="$FDEVICE"
    fi
}

if [ -z "$1" ] && [ -z "$FOX_BUILD_DEVICE" ]; then
    fox_get_target_device
fi

if [ "$1" = "$FDEVICE" ] || [ "$FOX_BUILD_DEVICE" = "$FDEVICE" ]; then
    export ALLOW_MISSING_DEPENDENCIES=true
    export LC_ALL="C"

    # OrangeFox build info
    export OF_MAINTAINER="ByteKnight-glitch"
    export FOX_VARIANT="EternalOF"

    # Samsung Exynos 9825 (Samsung Galaxy Note 10+ 5G (Korea) / d2xks)
    export FOX_SAMSUNG_DEVICE=1
    export OF_USE_LEGACY_BATTERY_SERVICES=1
    export OF_USE_LZMA_COMPRESSION=1

    # Size reduction for Samsung's 64.5 MB recovery partition
    export FOX_DRASTIC_SIZE_REDUCTION=1
    export FOX_DELETE_MAGISK_ADDON=1
    export FOX_DELETE_AROMAFM=1
    export FOX_ENABLE_APP_MANAGER=0
    export FOX_USE_NANO_EDITOR=0

    # Compatibility / OTA checks
    export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
    export OF_NO_MIUI_PATCH_WARNING=1
    export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1

    # Screen & notch layout (1440x3040, 19:9, center punch-hole)
    export OF_SCREEN_H=2280
    export OF_STATUS_H=85
    export OF_STATUS_INDENT_LEFT=48
    export OF_STATUS_INDENT_RIGHT=48
    export OF_HIDE_NOTCH=1
    export OF_CLOCK_POS=1
    export OF_ALLOW_DISABLE_NAVBAR=0

    # Flashlight & Quick Backup
    export OF_FLASHLIGHT_ENABLE=1
    export OF_FL_PATH1="/dev/fox_flash"
    export OF_QUICK_BACKUP_LIST="/boot;/data;"
fi
