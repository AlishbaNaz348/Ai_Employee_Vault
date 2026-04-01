# AI Employee Vault - Bronze Tier

This is a complete implementation of the Hackathon-0 Bronze Tier Personal AI Employee Foundation. The system implements a complete workflow for processing files with human-in-the-loop (HITL) safety mechanisms.

## System Architecture

The system follows a 4-layer architecture:
- **Layer 1 (Senses)**: File System Watcher monitoring file events
- **Layer 2 (Memory/GUI)**: Obsidian Vault for data storage and dashboard
- **Layer 3 (Brain)**: Claude Code for reasoning and decision-making
- **Layer 4 (Hands)**: Reserved for Silver+ tiers

## Components

### File System Watcher
- Located at `src/watchers/filesystem_watcher.py`
- Monitors the `Inbox/` folder continuously using Python `watchdog`
- Creates action files in `Needs_Action/` when new files appear
- Validates file types and rejects executables (.exe, .bat, .sh, .cmd)
- Implements idempotent startup to prevent duplicate processing on restart

### Orchestrator
- Located at `orchestrator.py`
- Polls `Needs_Action/` folder every 60 seconds
- Triggers Claude Code to process action files
- Updates the dashboard status
- Implements error handling, retry logic, and audit logging

### Vault Structure
- `Inbox/` - Manual file drops by user
- `Needs_Action/` - Files created by watchers with status tracking
- `Done/` - Successfully processed files moved here
- `Pending_Approval/` - Sensitive actions requiring human approval
- `Approved/` - Human-approved actions
- `Rejected/` - Human-rejected actions
- `Logs/` - JSON audit trail of all actions

### Agent Skills Framework
- Located in `.claude/skills/` directory
- `process_document.md` - Process incoming documents
- `update_dashboard.md` - Update dashboard status
- `create_approval_request.md` - Create approval requests for sensitive actions

## Process Management

The system includes scripts for managing the application lifecycle:

- `start.sh` - Starts both the file system watcher and orchestrator
- `stop.sh` - Stops both processes gracefully
- `restart.sh` - Restarts the entire system
- `ecosystem.config.js` - PM2 configuration for process management

## Usage

### Starting the System
```bash
./AI_Employee_Vault/start.sh
```

### Stopping the System
```bash
./AI_Employee_Vault/stop.sh
```

### Restarting the System
```bash
./AI_Employee_Vault/restart.sh
```

### Manual PM2 Management
```bash
# Start with PM2
pm2 start AI_Employee_Vault/ecosystem.config.js

# Stop with PM2
pm2 stop AI_Employee_Vault/ecosystem.config.js

# View status
pm2 status
```

## Security Features

- File type validation to prevent execution of potentially harmful files
- Human-in-the-loop approval for sensitive actions
- Complete audit logging of all actions
- Idempotent operations to prevent duplicate processing

## Success Criteria Met

- ✅ SC-001: File detection within 60 seconds
- ✅ SC-002: Claude processing within 2 minutes
- ✅ SC-003: Sensitive action flagging
- ✅ SC-004: 100% action logging
- ✅ SC-005: Crash recovery within 60 seconds
- ✅ SC-006: Dashboard shows 24-hour activity
- ✅ SC-007: New skills added with single .md file