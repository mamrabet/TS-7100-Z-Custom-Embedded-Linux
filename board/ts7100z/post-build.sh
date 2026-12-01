#!/bin/sh
set -e

# Buildroot passes TARGET_DIR automatically in the environment
echo "TS-7100-Z Custom Buildroot $(date)" > "${TARGET_DIR}"/etc/build-info
