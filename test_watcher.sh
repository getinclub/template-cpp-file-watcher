#!/bin/bash
set -e

# Build the watcher
make clean
make

# Setup test directory
mkdir -p test_assets
touch test_assets/existing.txt
rm -f changes.txt

# Run watcher in background
./watcher test_assets &
WATCHER_PID=$!

# Give it a second to start
sleep 1

# Perform modifications
touch test_assets/new_mesh.fbx
sleep 1
echo "update" > test_assets/existing.txt
sleep 1
rm test_assets/new_mesh.fbx
sleep 1

# Kill watcher
kill $WATCHER_PID || true

# Verify changes.txt
if [ ! -f changes.txt ]; then
    echo "ERROR: changes.txt was not created!"
    exit 1
fi

echo "--- changes.txt contents ---"
cat changes.txt
echo "----------------------------"

# Check if new_mesh.fbx addition was logged
if ! grep -qi "new_mesh.fbx" changes.txt; then
    echo "ERROR: new_mesh.fbx changes were not logged!"
    exit 1
fi

# Check if existing.txt modification was logged
if ! grep -qi "existing.txt" changes.txt; then
    echo "ERROR: existing.txt modification was not logged!"
    exit 1
fi

echo "SUCCESS: File Watcher correctly identified file operations."
exit 0
