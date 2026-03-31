#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: [Your Name] | Registration: [Your Reg No]
# Course: Open Source Software | Unit: 2
# Description: Loops through key system directories and reports
#              permissions, ownership, and disk usage.
#              Also checks for Git's config directory.
# ============================================================

# --- List of important directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/usr/share/doc")

# --- Git's typical config/data directories ---
GIT_CONFIG_DIRS=("/etc/gitconfig" "$HOME/.gitconfig" "$HOME/.git" "/usr/share/doc/git")

echo "================================================================"
echo "       DISK AND PERMISSION AUDITOR"
echo "================================================================"
echo ""

# --- Section 1: Standard system directory audit using a for loop ---
echo "  SYSTEM DIRECTORY AUDIT"
echo "  ----------------------"
printf "  %-20s %-25s %-10s\n" "Directory" "Permissions (type user group)" "Size"
printf "  %-20s %-25s %-10s\n" "---------" "-----------------------------" "----"

for DIR in "${DIRS[@]}"; do
    # Check if the directory exists before accessing it
    if [ -d "$DIR" ]; then
        # Extract permissions, owner user and group using awk
        # ls -ld format: drwxr-xr-x 2 root root 4096 Jan 1 00:00 /etc
        PERMS=$(ls -ld "$DIR" 2>/dev/null | awk '{print $1, $3, $4}')

        # Get disk usage using du, suppress error messages with 2>/dev/null
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted line
        printf "  %-20s %-25s %-10s\n" "$DIR" "$PERMS" "${SIZE:-N/A}"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[does not exist on this system]"
    fi
done

echo ""

# --- Section 2: Specific check for Git's config directory/files ---
echo "  GIT (CHOSEN SOFTWARE) — CONFIG & DATA LOCATIONS"
echo "  -------------------------------------------------"

for GIT_PATH in "${GIT_CONFIG_DIRS[@]}"; do
    if [ -e "$GIT_PATH" ]; then
        # Use ls -ld to get permissions for both files and directories
        PERMS=$(ls -ld "$GIT_PATH" 2>/dev/null | awk '{print $1, $3, $4}')
        TYPE="file"
        [ -d "$GIT_PATH" ] && TYPE="directory"

        echo "  [FOUND] $GIT_PATH ($TYPE)"
        echo "          Permissions: $PERMS"
        echo ""
    else
        echo "  [ABSENT] $GIT_PATH — not present on this system"
    fi
done

# --- Section 3: Check the global git configuration if git is installed ---
echo "  GIT GLOBAL CONFIGURATION SUMMARY"
echo "  ----------------------------------"
if command -v git &>/dev/null; then
    # Show global git config (user.name and user.email are most relevant)
    GIT_USERNAME=$(git config --global user.name 2>/dev/null)
    GIT_EMAIL=$(git config --global user.email 2>/dev/null)

    if [ -n "$GIT_USERNAME" ]; then
        echo "  git config user.name  : $GIT_USERNAME"
        echo "  git config user.email : $GIT_EMAIL"
    else
        echo "  No global git user config found."
        echo "  Set it with: git config --global user.name 'Your Name'"
    fi

    # Show where git stores system-level config
    GIT_EXEC_PATH=$(git --exec-path 2>/dev/null)
    echo "  git exec-path          : ${GIT_EXEC_PATH:-not found}"
else
    echo "  Git is not installed on this system."
fi

echo ""
echo "================================================================"
echo "  Security note: world-writable directories (permissions ending"
echo "  in 'w' for others) can be a security risk. /tmp is expected."
echo "================================================================"
