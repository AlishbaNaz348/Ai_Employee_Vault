#!/bin/bash
# Restart script for AI Employee Vault Bronze Tier

echo "Restarting AI Employee Vault Bronze Tier..."

# First stop any running processes
./AI_Employee_Vault/stop.sh

# Wait a moment
sleep 2

# Then start the system again
./AI_Employee_Vault/start.sh

echo "AI Employee Vault restarted."