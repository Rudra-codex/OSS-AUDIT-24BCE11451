#!/bin/bash
# ============================================================
# Script 4: Log File Analyzer
# Author: [Your Name] | Registration: [Your Reg No]
# Course: Open Source Software | Unit: 2 & 5
# Description: Reads a log file line by line, counts lines
#              matching a keyword, and prints a summary with
#              the last 5 matching lines.
# Usage: ./script4_log_analyzer.sh <logfile> [keyword]
# Example: ./script4_log_analyzer.sh /var/log/syslog error
# ============================================================

# --- Command-line arguments ---
LOGFILE=$1                  # First argument: path to the log file
KEYWORD=${2:-"error"}       # Second argument: keyword to search (default: "error")
COUNT=0                     # Counter to track matching lines
MAX_RETRIES=3               # Maximum retries if file is empty

echo "========================================"
echo "   LOG FILE ANALYZER"
echo "========================================"
echo ""

# --- Validate that a log file path was provided ---
if [ -z "$LOGFILE" ]; then
    echo "  [ERROR] No log file specified."
    echo "  Usage: $0 <logfile> [keyword]"
    echo "  Example: $0 /var/log/syslog error"
    exit 1
fi

# --- Check if the file exists ---
if [ ! -f "$LOGFILE" ]; then
    echo "  [ERROR] File not found: $LOGFILE"
    echo "  Common log files to try:"
    echo "    /var/log/syslog       (Debian/Ubuntu)"
    echo "    /var/log/messages     (RHEL/Fedora)"
    echo "    /var/log/auth.log     (authentication)"
    echo "    /var/log/dpkg.log     (package manager)"
    exit 1
fi

echo "  Log file : $LOGFILE"
echo "  Keyword  : '$KEYWORD' (case-insensitive)"
echo ""

# --- Do-while style retry loop if the file is empty ---
# This simulates a retry mechanism for temporarily empty files
RETRY=0
while [ ! -s "$LOGFILE" ]; do
    RETRY=$((RETRY + 1))
    echo "  [WARNING] File is empty. Retry $RETRY of $MAX_RETRIES..."
    sleep 1  # Wait 1 second before retrying

    # Exit with message after maximum retries
    if [ $RETRY -ge $MAX_RETRIES ]; then
        echo "  [ERROR] File is still empty after $MAX_RETRIES retries. Exiting."
        exit 1
    fi
done

echo "  Scanning log file..."
echo ""

# --- Read the log file line by line using a while-read loop ---
# IFS= prevents leading/trailing whitespace stripping
# -r prevents backslash interpretation
while IFS= read -r LINE; do
    # Check if the line contains the keyword (case-insensitive with -i flag)
    if echo "$LINE" | grep -iq "$KEYWORD"; then
        COUNT=$((COUNT + 1))   # Increment counter for each matching line
    fi
done < "$LOGFILE"  # Redirect file content into the while loop

# --- Display summary ---
echo "========================================"
echo "   ANALYSIS SUMMARY"
echo "========================================"
echo ""

TOTAL_LINES=$(wc -l < "$LOGFILE")
echo "  Total lines in file    : $TOTAL_LINES"
echo "  Lines matching keyword : $COUNT"

# Calculate percentage (integer math only in bash)
if [ "$TOTAL_LINES" -gt 0 ]; then
    PERCENT=$((COUNT * 100 / TOTAL_LINES))
    echo "  Match percentage       : ~${PERCENT}%"
fi

echo ""

# --- Print the last 5 matching lines for context ---
echo "  LAST 5 MATCHING LINES"
echo "  ----------------------"

MATCHES=$(grep -i "$KEYWORD" "$LOGFILE" 2>/dev/null)

if [ -n "$MATCHES" ]; then
    # Pipe the matches through tail to get only the last 5
    echo "$MATCHES" | tail -5 | while IFS= read -r MATCH_LINE; do
        # Truncate very long lines at 100 chars for readability
        echo "  > ${MATCH_LINE:0:100}"
    done
else
    echo "  No lines matched the keyword '$KEYWORD'."
fi

echo ""
echo "========================================"
echo "  Scan complete."
echo "========================================"
