#!/bin/bash
cd "$(dirname "$0")" || exit 1
export ICO_VR=1
export ICO_VR_EYE="${ICO_VR_EYE:-1728}"
export ICO_VR_HZ="${ICO_VR_HZ:-72}"
export TU_DEBUG="${TU_DEBUG:-sysmem}"
export ICO_RD_VU_SKIN_CHECK="${ICO_RD_VU_SKIN_CHECK:-0}"
export ICO_RD_ZERO_CUT="${ICO_RD_ZERO_CUT:-0}"
export ICO_RD_CRACK_REACH="${ICO_RD_CRACK_REACH:-1}"
export ICO_VR_UCLAMP="${ICO_VR_UCLAMP:-1024}"
cfg=userdata/config.toml
if [ -f "$cfg" ] && [ ! -e userdata/.scene-vr5 ]; then
    if grep -q '^resolution = "704x704"' "$cfg"; then
        sed -i "s/^resolution = \"704x704\"/resolution = \"${ICO_VR_EYE}x${ICO_VR_EYE}\"/" "$cfg"
        grep -q '^full_height' "$cfg" || sed -i '/^\[video\]/a full_height = true' "$cfg"
    fi
    touch userdata/.scene-vr5
fi
if [ -f "$cfg" ] && [ ! -e userdata/.scene-vr8 ]; then
    sed -i "s/^resolution = \"2016x2016\"/resolution = \"${ICO_VR_EYE}x${ICO_VR_EYE}\"/" "$cfg"
    touch userdata/.scene-vr8
fi
if [ -f "$cfg" ] && [ ! -e userdata/.filter-vr7 ]; then
    if grep -q '^texture_filter' "$cfg"; then
        sed -i 's/^texture_filter = "original"/texture_filter = "anisotropic"/' "$cfg"
    else
        sed -i '/^\[video\]/a texture_filter = "anisotropic"' "$cfg"
    fi
    touch userdata/.filter-vr7
fi
export LD_LIBRARY_PATH="$PWD${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec ./ico_pc "$@" > logs-vr-last.txt 2>&1
