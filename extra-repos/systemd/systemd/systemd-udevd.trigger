#!/bin/sh
# When adding new paths to trigger on here, make sure to also add them in
# triggers= in the APKBUILD.
TRIGGERPATHS="$*"

for triggerpath in $TRIGGERPATHS; do
	case "$triggerpath" in
		/usr/lib/udev/hwdb.d)
			echo "Running systemd-hwdb update..."
			systemd-hwdb update
			;;
		/usr/lib/udev/rules.d)
			echo "Running udevadm control --reload..."
			udevadm control --reload
			;;
	esac
done

exit 0
