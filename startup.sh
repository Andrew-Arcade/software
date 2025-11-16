#!/bin/bash

# Set a variable pointing to the folder containing this script.
# This makes the script use its own location (so it works when called from any CWD).
THIS_FOLDER="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Automatically find and make all .x86_64 files in apps/ executable.
find "$THIS_FOLDER/apps/" -type f -name "*.x86_64" -exec chmod +x {} \;

# Start the driver using box64.
box64 "$THIS_FOLDER/apps/driver/driver.x86_64"