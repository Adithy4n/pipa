#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2021-2026 The OrangeFox Recovery Project
#
#	OrangeFox is free software: you can redistribute it and/or modify
#	it under the terms of the GNU General Public License as published by
#	the Free Software Foundation, either version 3 of the License, or
#	any later version.
#
#	OrangeFox is distributed in the hope that it will be useful,
#	but WITHOUT ANY WARRANTY; without even the implied warranty of
#	MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#	GNU General Public License for more details.
#
# 	This software is released under GPL version 3 or any later version.
#	See <http://www.gnu.org/licenses/>.
#
# 	Please maintain this if you use this script or any part of it
#


# This file is sourced by envsetup, so it needs bash
if [ -z "$BASH_VERSION" ]; then
    echo "ERROR! This script requires bash. Run '/bin/bash' and build again."
    return 1 2>/dev/null || exit 1
fi

export AERA_BUILD_DEVICE="pipa"
export AERA_VANILLA_BUILD=1
export AERA_VIRTUAL_AB_DEVICE=1
export AERA_RECOVERY_SYSTEM_PARTITION="/dev/block/mapper/system"
export AERA_RECOVERY_VENDOR_PARTITION="/dev/block/mapper/vendor"

# binaries
export AERA_USE_BASH_SHELL=1
export AERA_ASH_IS_BASH=1
export AERA_USE_TAR_BINARY=1
export AERA_USE_XZ_UTILS=1
export AERA_USE_LZ4_BINARY=1
export AERA_USE_ZSTD_BINARY=1
export AERA_USE_DATE_BINARY=1
export AERA_USE_FSCK_EROFS_BINARY=1
export AERA_USE_BUSYBOX_BINARY=1
export AERA_USE_PATCHELF_BINARY=1
export AERA_DELETE_AROMAFM=1

# instruct magiskboot v24+ to always patch the vbmeta header when patching the recovery/boot image; do *not* remove!
export AERA_PATCH_VBMETA_FLAG="1"

# use the latest magiskboot binary
export AERA_USE_UPDATED_MAGISKBOOT=1

# vendor_boot-as-recovery
if [ "$AERA_VENDOR_BOOT_RECOVERY" = "1" ]; then
    export AERA_VARIANT="vBaR"
    export AERA_INSTALLER_VENDOR_BOOT_RAMDISK_INSTALL=1
fi
