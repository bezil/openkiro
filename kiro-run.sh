#!/bin/bash
# Portable Kiro CLI Launcher for Termux/Android
# This script uses proot to provide a standard Linux environment, 
# resolving SSL, DNS, and Library issues common in Termux.

# --- CONFIGURATION ---
# If you installed Ubuntu via a different method, change this path:
ROOTFS_PATH="/data/data/com.termux/files/usr/var/lib/udroid/installed-filesystems/udroid-jammy-xfce4"
# Path to your kiro-cli binary:
KIRO_BIN="$HOME/.local/bin/kiro-cli"
# ---------------------

unset LD_PRELOAD

proot -L \
  -b /dev \
  -b /dev/urandom:/dev/random \
  -b /proc \
  -b /proc/self/fd:/dev/fd \
  -b /proc/self/fd/0:/dev/stdin \
  -b /proc/self/fd/1:/dev/stdout \
  -b /proc/self/fd/2:/dev/stderr \
  -b /sys \
  -b $TERMUX_PREFIX/tmp:/tmp \
  -b /data/dalvik-cache \
  -b $HOME \
  -b /sdcard:/sdcard \
  -b /system \
  -b /vendor \
  -b $TERMUX_PREFIX \
  --rootfs=$ROOTFS_PATH \
  $KIRO_BIN "$@"
