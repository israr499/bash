#!/bin/bash

AUTHOR="Israr Ayub"
DATE=$(date "+%A, %d %B %Y")
TIME=$(date "+%I:%M %p")
HOSTNAME=$(hostname)
USER=$(whoami)
OS=$(uname -o)
KERNEL=$(uname -r)
UPTIME=$(uptime -p)
SHELL_NAME=$(basename "$SHELL")
CPU=$(grep -m1 "model name" /proc/cpuinfo | cut -d ':' -f2 | xargs)
RAM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
RAM_USED=$(free -h  | awk '/^Mem:/ {print $3}')
DISK_USED=$(df -h / | awk 'NR==2 {print $3}')
DISK_TOTAL=$(df -h / | awk 'NR==2 {print $2}')
DISK_PERCENT=$(df -h / | awk 'NR==2 {print $5}')

echo ""
cat << EOF
╔══════════════════════════════════════════════╗
║          SYSTEM INFO REPORT                  ║
╚══════════════════════════════════════════════╝

  Script by : $AUTHOR
  Date       : $DATE
  Time       : $TIME

──────────────────────────────────────────────
  MACHINE
──────────────────────────────────────────────
  Hostname   : $HOSTNAME
  User       : $USER
  OS         : $OS
  Kernel     : $KERNEL
  Uptime     : $UPTIME
  Shell      : $SHELL_NAME

──────────────────────────────────────────────
  HARDWARE
──────────────────────────────────────────────
  CPU        : $CPU
  RAM        : $RAM_USED used / $RAM_TOTAL total
  Disk (/)   : $DISK_USED used / $DISK_TOTAL total ($DISK_PERCENT full)

══════════════════════════════════════════════
EOF
echo ""
