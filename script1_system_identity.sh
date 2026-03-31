#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: [Your Name] | Registration: [Your Reg No]
# Course: Open Source Software | Unit: 1 & 2
# Description: Displays a welcome screen with system info
#              relevant to the Open Source Audit project (Git)
# ============================================================

# --- Variables ---
STUDENT_NAME="[Your Name]"          # Replace with your name
REG_NUMBER="[Your Reg No]"          # Replace with your registration number
SOFTWARE_CHOICE="Git"               # Chosen open-source software

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                  # Kernel version (e.g., 5.15.0-91-generic)
DISTRO=$(cat /etc/os-release 2>/dev/null | grep PRETTY_NAME | cut -d'"' -f2)
# Fallback if PRETTY_NAME not found
if [ -z "$DISTRO" ]; then
    DISTRO=$(uname -s)
fi

USER_NAME=$(whoami)                 # Currently logged-in username
HOME_DIR=$HOME                      # Home directory of current user
UPTIME=$(uptime -p 2>/dev/null || uptime)  # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')       # e.g., Monday, 30 March 2026
CURRENT_TIME=$(date '+%H:%M:%S %Z')        # e.g., 14:30:00 IST
OS_LICENSE="GPL v2 (GNU General Public License version 2)"  # Linux Kernel license

# --- Display header ---
echo "================================================================"
echo "        OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "================================================================"
echo " Student  : $STUDENT_NAME ($REG_NUMBER)"
echo " Software : $SOFTWARE_CHOICE"
echo "================================================================"

# --- Display system information ---
echo ""
echo "  SYSTEM INFORMATION"
echo "  ------------------"
echo "  Distribution  : $DISTRO"
echo "  Kernel Version: $KERNEL"
echo "  Logged-in User: $USER_NAME"
echo "  Home Directory: $HOME_DIR"
echo "  System Uptime : $UPTIME"
echo "  Date          : $CURRENT_DATE"
echo "  Time          : $CURRENT_TIME"

# --- Display OS license information ---
echo ""
echo "  OPERATING SYSTEM LICENSE"
echo "  ------------------------"
echo "  The Linux Kernel running on this system is licensed under:"
echo "  $OS_LICENSE"
echo ""
echo "  This means you have the freedom to:"
echo "    [0] Run the OS for any purpose"
echo "    [1] Study and modify the kernel source code"
echo "    [2] Redistribute copies freely"
echo "    [3] Distribute your modified versions"
echo ""

# --- Display chosen software (Git) info if installed ---
echo "  CHOSEN SOFTWARE: $SOFTWARE_CHOICE"
echo "  -------------------------"
if command -v git &>/dev/null; then
    GIT_VERSION=$(git --version)
    echo "  Status  : INSTALLED"
    echo "  Version : $GIT_VERSION"
    echo "  License : GPL v2 (same as the Linux Kernel)"
else
    echo "  Status  : NOT INSTALLED — install with: sudo apt install git"
fi

echo ""
echo "================================================================"
echo "  Audit initialized. Happy exploring open source!"
echo "================================================================"
