#
# This file is part of the OrangeFox Recovery Project
#
export LC_ALL="C"
export FOX_AB_DEVICE=1
export OF_AB_DEVICE_WITH_RECOVERY_PARTITION=1
export OF_USE_LZ4_COMPRESSION=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_LZ4_BINARY=1
export FOX_USE_ZSTD_BINARY=1
export FOX_USE_DATE_BINARY=1
export OF_TWRP_COMPATIBILITY_MODE=1
export OF_NO_RELOAD_AFTER_DECRYPTION=1
export OF_NO_TREBLE_COMPATIBILITY_CHECK=1
export FOX_DELETE_AROMAFM=1
export OF_USE_GREEN_LED=0
export FOX_VANILLA_BUILD=1
export OF_NO_MIUI_PATCH_WARNING=1
export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1
export FOX_USE_GREP_BINARY=1
export FOX_USE_BUSYBOX_BINARY=1
export FOX_USE_XZ_UTILS=1
export OF_FORCE_PREBUILT_KERNEL=1
export OF_ENABLE_LPTOOLS=1
export OF_ENABLE_ALL_PARTITION_TOOLS=1
export FOX_VIRTUAL_AB_DEVICE=1
export OF_DYNAMIC_FULL_SIZE=11811160064
export OF_ENABLE_FS_COMPRESSION=1
export OF_DISPLAY_FORMAT_FILESYSTEMS_DEBUG_INFO=1
export FOX_SETTINGS_ROOT_DIRECTORY=/persist
export FOX_ALLOW_EARLY_SETTINGS_LOAD=1
export OF_UNBIND_SDCARD_F2FS=1
export OF_WIPE_METADATA_AFTER_DATAFORMAT=1
export FOX_USE_UPDATED_MAGISKBOOT=1
export OF_FORCE_DATA_FORMAT_F2FS=1
export FOX_MOVE_MAGISK_INSTALLER_TO_RAMDISK=1
export FOX_USE_FSCK_EROFS_BINARY=1
export FOX_USE_PATCHELF_BINARY=1
export OF_OPTIONS_LIST_NUM=6
export OF_USE_DMCTL=1
export OF_USE_AIDL_BOOT_CONTROL=1
export FOX_ENABLE_KERNELSU_SUPPORT=1
export FOX_ENABLE_KERNELSU_NEXT_SUPPORT=1
unset FOX_ENABLE_SUKISU_SUPPORT
export FOX_VARIANT="Xiaomi_socrates"
export FOX_MAINTAINER_PATCH_VERSION=$(date +%y%m%d)
export OF_MAINTAINER="judebun"
export OF_MAGISK="/tmp/misc/Magisk-v30.7.zip"
export FOX_USE_SPECIFIC_MAGISK_ZIP=/tmp/misc/Magisk-v30.7.zip
export OF_SCREEN_H=2400

if [ -f "/home/jdbn/android/Magisk-v30.7.zip" ]; then
    mkdir -p /tmp/misc
    cp /home/jdbn/android/Magisk-v30.7.zip "$OF_MAGISK"
    echo "-- Successfully copied Magisk v30.7 to \"$OF_MAGISK\"."
fi

if [ -n "$FOX_USE_SPECIFIC_MAGISK_ZIP" ] && [ ! -f "$OF_MAGISK" ]; then
    echo "-- File \"$OF_MAGISK\" not found ..."
    echo "-- Downloading Magisk v30.7 ..."
    mkdir -p /tmp/misc
    if command -v wget >/dev/null 2>&1; then
        wget -O "$OF_MAGISK" https://github.com/topjohnwu/Magisk/releases/download/v30.7/Magisk-v30.7.apk
    elif command -v curl >/dev/null 2>&1; then
        curl -L -o "$OF_MAGISK" https://github.com/topjohnwu/Magisk/releases/download/v30.7/Magisk-v30.7.apk
    else
        echo "-- Error: neither wget nor curl is installed; cannot download Magisk v30.7."
        return 1 2>/dev/null || exit 1
    fi

    if [ ! -s "$OF_MAGISK" ]; then
        echo "-- Error: failed to download Magisk v30.7 to \"$OF_MAGISK\"."
        rm -f "$OF_MAGISK"
        return 1 2>/dev/null || exit 1
    fi

    echo "-- Successfully downloaded Magisk v30.7 to \"$OF_MAGISK\"."
fi
export OF_STATUS_H=111
export OF_STATUS_INDENT_LEFT=30
export OF_STATUS_INDENT_RIGHT=30
export OF_HIDE_NOTCH=1
export OF_SUPPORT_VBMETA_AVB2_PATCHING=1
export OF_ENABLE_FRP_ADDON=1
export OF_ENABLE_WLAN=1

F=$(find "device" -maxdepth 2 -name "socrates")
if [ -n "$F" ] && [ -f bootable/recovery/gui/theme/portrait_hdpi/splash.xml ]; then
    cp -fp bootable/recovery/gui/theme/portrait_hdpi/splash.xml "$F"/recovery/root/twres/splash.xml
    sed -i 's/value="#D34E38"/value="#000000"/g' "$F"/recovery/root/twres/splash.xml
    sed -i 's/value="#FF8038"/value="#000000"/g' "$F"/recovery/root/twres/splash.xml
fi
