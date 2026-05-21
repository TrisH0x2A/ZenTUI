#!/bin/bash
# Zentui Demo Builder

set -e

echo "Building all Zentui demos..."
echo "--------------------------------"

cd "$(dirname "$0")/../examples"
make clean
make

echo "--------------------------------"
echo "Build complete! Binaries are in examples/build/"
