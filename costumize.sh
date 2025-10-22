#!/system/bin/sh

# Custom setup if needed
MODDIR=${0%/*}

# Ensure BusyBox is available (user must install separately)
if ! command -v busybox >/dev/null; then
  abort "BusyBox not found! Install BusyBox-NDK Magisk module first."
fi

# Link the tool to /system/bin if needed (handled in update-binary)