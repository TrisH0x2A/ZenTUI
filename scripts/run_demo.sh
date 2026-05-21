#!/bin/bash
# Zentui Interactive Demo Runner

set -e

DIR="$(dirname "$0")/../examples/build"

if [ ! -d "$DIR" ]; then
    echo "Build directory not found. Building demos first..."
    "$(dirname "$0")/build_all.sh"
fi

# Find all executables
DEMOS=($(find "$DIR" -type f -executable -name "demo_*"))

if [ ${#DEMOS[@]} -eq 0 ]; then
    echo "No compiled demos found. Try running scripts/build_all.sh"
    exit 1
fi

echo ""
echo "Welcome to Zentui Interactive Demos!"
echo "=========================================="
echo "Please select a demo to run:"

# Use select for a simple CLI menu
PS3="Enter a number (1-${#DEMOS[@]}) or 'q' to quit: "

select DEMO_PATH in "${DEMOS[@]}"; do
    if [ "$REPLY" == "q" ]; then
        echo "Goodbye!"
        exit 0
    elif [ -n "$DEMO_PATH" ]; then
        echo "Running $(basename "$DEMO_PATH")..."
        sleep 1
        # Execute the demo
        "$DEMO_PATH"
        break
    else
        echo "Invalid selection."
    fi
done
