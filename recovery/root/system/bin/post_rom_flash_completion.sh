#!/system/bin/sh -x
#
#	This file is part of the OrangeFox Recovery Project
# 	Copyright (C) 2026 The OrangeFox Recovery Project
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
#

MB="/system/bin/magiskboot"
W="/tmp/vbwork"

LOGMSG() {
	echo "$@" >> /tmp/recovery.log
}

restore_vboot() {
	local a=$(getprop orangefox.vendor_boot.recovery)
	local b=$(getprop tw_is_vendor_boot)
	local slot=$(getprop ro.boot.slot_suffix)
	local fox=/tmp/fox_vboot_backup.img
	local root=/dev/block/bootdevice/by-name/vendor_boot
	local other d img

	[ -s "$fox" ] && [ -n "$slot" ] || return 0
	[ "$a" = "true" ] || [ "$b" = "1" ] || return 0
	[ -x "$MB" ] || { LOGMSG "E: magiskboot missing"; return 1; }
	if [ "$slot" = "_a" ]; then other=${root}_b; else other=${root}_a; fi

	rm -rf "$W"; mkdir -p "$W/rom/rd" "$W/fox/rd"
	dd if="$other" of="$W/rom.img" bs=1M || return 1

	# unpack both images and extract both ramdisks
	for d in rom fox; do
		if [ $d = rom ]; then img="$W/rom.img"; else img="$fox"; fi
		cd "$W/$d" && $MB unpack "$img" || return 1
		cd rd && toybox cpio -idu < ../ramdisk.cpio || return 1
	done

	# replace only lib/modules in the old ramdisk
	[ -d "$W/rom/rd/lib/modules" ] || { LOGMSG "E: no ROM modules"; return 1; }
	rm -rf "$W/fox/rd/lib/modules"
	mkdir -p "$W/fox/rd/lib"
	cp -a "$W/rom/rd/lib/modules" "$W/fox/rd/lib/" || return 1

	# pack it into the ROM image
	cd "$W/fox/rd" || return 1
	find . -mindepth 1 | toybox cpio -o -H newc > "$W/rom/ramdisk.cpio" || return 1
	cd "$W/rom" && $MB repack "$W/rom.img" "$W/new.img" || return 1

	[ -s "$W/new.img" ] && [ $(stat -c %s "$W/new.img") -le $(blockdev --getsize64 "$other") ] || { LOGMSG "E: bad image size"; return 1; }
	dd if="$W/new.img" of="$other" bs=1M || return 1
	sync
	cd /tmp; rm -rf "$W"
	LOGMSG "I: OrangeFox restored"
}

restore_vboot
ret=$?
[ $ret = 0 ] || LOGMSG "E: restore failed"
exit $ret
