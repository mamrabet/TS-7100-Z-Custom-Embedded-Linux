#!/bin/sh
set -e

BOARD_DIR="$(dirname "$0")"

"${HOST_DIR}/bin/mkimage" -A arm -T script -C none -n "TS-7100-Z Boot" \
    -d "${BOARD_DIR}/boot.cmd" "${BINARIES_DIR}/boot.scr"

support/scripts/genimage.sh -c "${BOARD_DIR}/genimage.cfg"
