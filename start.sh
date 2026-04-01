#!/bin/bash
# Start script for AI Employee Vault Bronze Tier

VAULT_DIR="./AI_Employee_Vault"

echo "Starting AI Employee Vault Bronze Tier..."

# Start the file system watcher in the background
echo "Starting file system watcher..."
cd "$VAULT_DIR"
nohup python src/watchers/filesystem_watcher.py > watcher.log 2>&1 &
WATCHER_PID=$!
echo "Watcher PID: $WATCHER_PID"

# Change back to parent directory and start orchestrator
cd ..

echo "Starting orchestrator..."
nohup python orchestrator.py > orchestrator.log 2>&1 &
ORCH_PID=$!
echo "Orchestrator PID: $ORCH_PID"

# Store PIDs for potential stop script
echo "$WATCHER_PID" > "$VAULT_DIR/watcher.pid"
echo "$ORCH_PID" > orchestrator.pid

echo "Both processes started successfully!"
echo "Watcher logs: $VAULT_DIR/watcher.log"
echo "Orchestrator logs: orchestrator.log"