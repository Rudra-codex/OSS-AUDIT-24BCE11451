#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: [Your Name] | Registration: [Your Reg No]
# Course: Open Source Software | Unit: 2
# Description: Checks if chosen software (git) is installed,
#              fetches its version, and prints a philosophy note
#              using a case statement.
# ============================================================

# --- Package to inspect (our chosen software) ---
PACKAGE="git"

# --- Detect the package manager available on this system ---
if command -v rpm &>/dev/null; then
    PKG_MANAGER="rpm"
elif command -v dpkg &>/dev/null; then
    PKG_MANAGER="dpkg"
else
    PKG_MANAGER="unknown"
fi

echo "========================================"
echo "   FOSS PACKAGE INSPECTOR"
echo "========================================"
echo " Package       : $PACKAGE"
echo " Pkg Manager   : $PKG_MANAGER"
echo "========================================"
echo ""

# --- Check if the package is installed (if-then-else) ---
if command -v "$PACKAGE" &>/dev/null; then
    echo "[✔] $PACKAGE is INSTALLED on this system."
    echo ""

    # --- Retrieve version and license info based on package manager ---
    echo "  PACKAGE DETAILS"
    echo "  ---------------"

    if [ "$PKG_MANAGER" = "rpm" ]; then
        # RPM-based systems (Fedora, RHEL, CentOS)
        rpm -qi "$PACKAGE" 2>/dev/null | grep -E 'Version|License|Summary|URL' | \
            while IFS=: read -r key value; do
                printf "  %-10s: %s\n" "$key" "$value"
            done
    elif [ "$PKG_MANAGER" = "dpkg" ]; then
        # Debian-based systems (Ubuntu, Debian, Mint)
        dpkg -s "$PACKAGE" 2>/dev/null | grep -E '^Version|^Homepage|^Description' | \
            while IFS=: read -r key value; do
                printf "  %-12s: %s\n" "$key" "$value"
            done

        # Also show the installed version via git itself
        GIT_VER=$(git --version 2>/dev/null)
        echo "  Installed     : $GIT_VER"
    else
        # Fallback: use the binary itself
        "$PACKAGE" --version 2>/dev/null
    fi

    echo ""
    echo "  LICENSE: GPL v2"
    echo "  SOURCE : https://github.com/git/git"

else
    # --- Package not found ---
    echo "[✘] $PACKAGE is NOT INSTALLED on this system."
    echo ""
    echo "  To install on Debian/Ubuntu  : sudo apt install git"
    echo "  To install on Fedora/RHEL    : sudo dnf install git"
    echo "  To install on Arch Linux     : sudo pacman -S git"
fi

echo ""
echo "========================================"
echo "   OPEN SOURCE PHILOSOPHY NOTE"
echo "========================================"
echo ""

# --- Case statement: print a philosophy note based on package name ---
case "$PACKAGE" in
    git)
        echo "  Git — Linus Torvalds built it in 2005 after BitKeeper"
        echo "  revoked its free license from the Linux kernel project."
        echo "  Git proves that when proprietary tools fail the community,"
        echo "  the community builds something better — and shares it freely."
        ;;
    httpd | apache2)
        echo "  Apache HTTP Server: the web server that built the open internet."
        echo "  Born in 1995 from a collection of patches, it demonstrated"
        echo "  that collaborative development could outperform corporate rivals."
        ;;
    mysql | mariadb)
        echo "  MySQL: open source at the heart of millions of applications."
        echo "  Its dual-license model (GPL + commercial) shows that open"
        echo "  source and commercial sustainability can coexist."
        ;;
    firefox)
        echo "  Firefox: a nonprofit browser fighting for an open web."
        echo "  Mozilla's mission proves that a community can push back"
        echo "  against corporate browser monopolies with free software."
        ;;
    vlc)
        echo "  VLC: plays anything — built by university students in Paris."
        echo "  Originally created to stream video over a campus network,"
        echo "  now used by hundreds of millions worldwide. Free forever."
        ;;
    python3 | python)
        echo "  Python: a language shaped entirely by its community."
        echo "  The PSF license makes Python freely usable by anyone,"
        echo "  fueling everything from science to AI to web development."
        ;;
    libreoffice)
        echo "  LibreOffice: born from a community fork of OpenOffice."
        echo "  A real lesson in governance — when Oracle's stewardship"
        echo "  faltered, the community forked and built something stronger."
        ;;
    *)
        # Default case for unrecognized packages
        echo "  '$PACKAGE' is part of the open-source ecosystem."
        echo "  Open source software gives you the freedom to use, study,"
        echo "  modify, and share — empowering users over corporations."
        ;;
esac

echo ""
echo "========================================"
