#!/bin/sh

echo "Loading firmware"

/usr/bin/msm-firmware-loader.sh

# trigger qcom pas firmware reload
if modprobe -qn qcom_q6v5_pas; then
	rmmod -f qcom_q6v5_pas
	modprobe qcom_q6v5_pas
fi
