#!/bin/bash
# Stop script for AI Employee Vault Bronze Tier

VAULT_DIR="./AI_Employee_Vault"

echo "Stopping AI Employee Vault Bronze Tier..."

# Read and kill the watcher process
if [ -f "$VAULT_DIR/watcher.pid" ]; then
    WATCHER_PID=$(cat "$VAULT_DIR/watcher.pid")
    if ps -p $WATCHER_PID > /dev/null; then
        echo "Stopping watcher (PID: $WATCHER_PID)..."
        kill $WATCHER_PID
        rm "$VAULT_DIR/watcher.pid"
    else
        echo "Watcher process not running"
    fi
else
    echo "No watcher PID file found"
fi

# Read and kill the orchestrator process
if [ -f "orchestrator.pid" ]; then
    ORCH_PID=$(cat orchestrator.pid)
    if ps -p $ORCH_PID > /dev/null; then
        echo "Stopping orchestrator (PID: $ORCH_PID)..."
        kill $ORCH_PID
        rm orchestrator.pid
    else
        echo "Orchestrator process not running"
    fi
else
    echo "No orchestrator PID file found"
fi

echo "AI Employee Vault stopped."