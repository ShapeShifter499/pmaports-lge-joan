#!/bin/sh
# When adding new paths to trigger on here, make sure to also add them in
# triggers= in the APKBUILD.
TRIGGERPATHS="$*"

for triggerpath in $TRIGGERPATHS; do
	case "$triggerpath" in
		/usr/lib/systemd/catalog)
			echo "Running journalctl --update-catalog..."
			journalctl --update-catalog
			;;
	esac
done

exit 0
