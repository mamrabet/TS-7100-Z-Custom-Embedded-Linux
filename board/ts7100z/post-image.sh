#!/bin/sh
set -e

BOARD_DIR="$(dirname "$0")"

mkdir -p ""${BINARIES_DIR}"/extlinux"
cp ${BOARD_DIR}/extlinux.conf "${BINARIES_DIR}"/extlinux  

support/scripts/genimage.sh -c ""${BOARD_DIR}"/genimage.cfg"
