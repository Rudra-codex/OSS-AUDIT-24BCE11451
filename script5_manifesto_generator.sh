#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: [Your Name] | Registration: [Your Reg No]
# Course: Open Source Software | Unit: 5
# Description: Asks the user three interactive questions and
#              generates a personalised open-source manifesto,
#              saving it to a .txt file.
# Concepts: read, string concatenation, file output (>>, >),
#           date command, aliases (demonstrated via comment)
# ============================================================

# --- Alias concept demonstration ---
# In a real interactive shell session, you might use:
#   alias today='date +"%d %B %Y"'
# Aliases don't persist inside scripts, but the concept is:
# they are shorthand names that map to longer commands.
# We replicate the same idea here with a function:

# Function to get today's date in a readable format
today() {
    date '+%d %B %Y'
}

# ============================================================
# MAIN SCRIPT BEGINS
# ============================================================

clear  # Clear the screen for a clean presentation

echo "================================================================"
echo "     THE OPEN SOURCE MANIFESTO GENERATOR"
echo "     Powered by: Bash + Your Thoughts"
echo "================================================================"
echo ""
echo "  This script will ask you three short questions and craft"
echo "  a personalised manifesto about what open source means to you."
echo ""
echo "  Press ENTER after each answer."
echo "----------------------------------------------------------------"
echo ""

# --- Question 1: An open-source tool they use daily ---
# 'read -p' displays the prompt on the same line before reading input
read -p "  1. Name one open-source tool you use every day: " TOOL

# --- Question 2: What 'freedom' means to them (one word) ---
read -p "  2. In one word, what does 'freedom' mean to you?  " FREEDOM

# --- Question 3: Something they would build and share freely ---
read -p "  3. Name one thing you would build and share freely: " BUILD

echo ""
echo "  [Generating your manifesto...]"
echo ""
sleep 1  # Small pause for dramatic effect

# --- Prepare variables for output ---
DATE=$(today)                           # Use our function (alias equivalent)
AUTHOR=$(whoami)                        # Get the current Linux username
OUTPUT="manifesto_${AUTHOR}.txt"        # Output filename with username embedded

# --- Compose the manifesto by concatenating strings ---
# We build the content line by line using >> to append to the file
# First, > clears (or creates) the file, then >> appends each line

# Clear or create the output file (> overwrites)
> "$OUTPUT"

# --- Write the manifesto header ---
echo "================================================================" >> "$OUTPUT"
echo "           MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "           Written by: $AUTHOR" >> "$OUTPUT"
echo "           Date       : $DATE" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Write the main manifesto paragraph using concatenated strings ---
# String concatenation in bash: just place variables next to text
PARA1="Every day, I rely on $TOOL — a tool that someone built, shared, and"
PARA2="gave freely to the world. That act of generosity is not small. It is"
PARA3="the foundation of modern computing."

PARA4="To me, freedom means $FREEDOM. In the world of software, that freedom"
PARA5="takes the form of source code — the ability to read what a program does,"
PARA6="to change it when it falls short, and to share those improvements with"
PARA7="everyone who comes after you."

PARA8="One day, I intend to build $BUILD and release it under an open-source"
PARA9="license. Not because I have to, but because I believe knowledge grows"
PARA10="when it is shared. Standing on the shoulders of giants is only meaningful"
PARA11="if you reach down and pull the next person up."

# --- Write paragraphs to file ---
echo "$PARA1" >> "$OUTPUT"
echo "$PARA2" >> "$OUTPUT"
echo "$PARA3" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "$PARA4" >> "$OUTPUT"
echo "$PARA5" >> "$OUTPUT"
echo "$PARA6" >> "$OUTPUT"
echo "$PARA7" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "$PARA8" >> "$OUTPUT"
echo "$PARA9" >> "$OUTPUT"
echo "$PARA10" >> "$OUTPUT"
echo "$PARA11" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# --- Write the closing ---
echo "----------------------------------------------------------------" >> "$OUTPUT"
echo "  Open source is not just a license. It is a philosophy —" >> "$OUTPUT"
echo "  a belief that the tools of the future should be free." >> "$OUTPUT"
echo "----------------------------------------------------------------" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Signed: $AUTHOR" >> "$OUTPUT"
echo "  Date  : $DATE" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"

# --- Confirm the file was saved ---
echo "----------------------------------------------------------------"
echo "  [✔] Manifesto saved to: $OUTPUT"
echo "----------------------------------------------------------------"
echo ""

# --- Display the full manifesto to the screen ---
cat "$OUTPUT"
