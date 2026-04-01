# Hackathon-0 Bronze Tier: Implementation Plan

## 1. Overview
This document outlines the implementation plan for the Bronze Tier Personal AI Employee Foundation. The system will be built using the SpecKit Plus framework with focus on local-first architecture, human-in-the-loop safety, and modular skill-based AI behavior.

## 2. Architecture Components

### 2.1 Vault Structure
The system will implement the following folder structure:
```
AI_Employee_Vault/
├── Dashboard.md
├── Company_Handbook.md
├── Inbox/
├── Needs_Action/
├── Done/
├── Pending_Approval/
├── Approved/
├── Rejected/
└── Logs/
```

### 2.2 File System Watcher
- Technology: Python with `watchdog` library
- Purpose: Monitor `Inbox/` folder for new files
- Behavior: Event-driven (not polling), creates action files in `Needs_Action/`
- Security: Validates file types, rejects executables

### 2.3 Orchestrator
- Technology: Python with polling mechanism
- Purpose: Monitor `Needs_Action/` folder and trigger Claude Code
- Behavior: Checks every 60 seconds, ensures Claude not already running
- Error handling: Retry logic with max 3 attempts

### 2.4 Claude Code Integration
- Purpose: Process action files and execute AI tasks
- Behavior: Reads Company_Handbook.md, follows agent skills
- Output: Moves files to appropriate folders, updates dashboard

### 2.5 Agent Skills Framework
- Location: `.claude/skills/` directory
- Format: Markdown files with step-by-step procedures
- Initial skills: process_document.md, update_dashboard.md, create_approval_request.md

### 2.6 Process Management
- Technology: PM2 for process management
- Purpose: Ensure 24/7 operation, auto-restart on crashes
- Configuration: Ecosystem file for managing both watcher and orchestrator

## 3. Implementation Phases

### Phase 1: Environment Setup
1. Create project directory structure
2. Initialize Python project with uv
3. Set up virtual environment
4. Install required dependencies

### Phase 2: Vault Structure Creation
1. Create the vault folder structure
2. Generate initial Dashboard.md template
3. Generate initial Company_Handbook.md with basic rules
4. Create skills directory with initial skill files

### Phase 3: File System Watcher Implementation
1. Implement the Python watcher script using `watchdog`
2. Add file validation logic
3. Implement idempotent startup functionality
4. Add metadata extraction for action files
5. Test file detection functionality

### Phase 4: Orchestrator Implementation
1. Implement the polling orchestrator
2. Add Claude Code triggering logic
3. Implement error handling and retry logic
4. Add dashboard update functionality
5. Test orchestrator functionality

### Phase 5: Agent Skills Implementation
1. Create process_document.md skill
2. Create update_dashboard.md skill
3. Create create_approval_request.md skill
4. Test skill execution with Claude Code

### Phase 6: Process Management Setup
1. Configure PM2 ecosystem file
2. Add start/stop/restart scripts
3. Test auto-restart functionality
4. Test persistence across reboots

### Phase 7: Testing and Verification
1. End-to-end functionality testing
2. Test all success criteria (SC-001 to SC-007)
3. Test security validations
4. Test crash recovery
5. Performance testing

## 4. Technology Stack

### Backend
- Python 3.14.2 (installed)
- watchdog library for file system monitoring
- subprocess for Claude Code integration
- json for audit logging
- pathlib for path operations

### Process Management
- PM2 6.0.14 (installed) for process management
- Node.js v24.12.0 (installed) for PM2

### Package Management
- uv 0.10.10 (installed) for Python dependency management

### Frontend/Interface
- Obsidian v1.12.7 (installed) for vault dashboard
- Markdown files for configuration and skills

## 5. Dependencies
- watchdog: For file system monitoring
- python-dotenv: For environment variable management
- pytest: For testing
- uv: For package management

## 6. Risk Analysis

### High Risk
- Claude Code integration: May have unexpected behavior with file operations
- Process management: PM2 may not properly handle Claude Code sessions

### Medium Risk
- File validation: Complex file type detection may miss some executables
- Concurrent access: Race conditions when multiple files are processed

### Low Risk
- Dashboard updates: Minor formatting issues unlikely to break functionality
- Audit logging: JSON serialization failures can be handled gracefully

## 7. Success Metrics
- SC-001: File detection within 60 seconds
- SC-002: Claude processing within 2 minutes
- SC-003: Sensitive action flagging
- SC-004: 100% action logging
- SC-005: Crash recovery within 60 seconds
- SC-006: Dashboard shows 24-hour activity
- SC-007: New skills added with single .md file

## 8. Timeline Estimate
- Phase 1-2: 1 day (environment and structure)
- Phase 3-4: 2 days (core functionality)
- Phase 5-6: 1 day (skills and management)
- Phase 7: 1 day (testing and verification)
- Total: 5 days for complete implementation

## 9. Deliverables
- Complete vault structure with all required folders
- Working file system watcher with idempotent startup
- Functional orchestrator with Claude Code integration
- Three initial agent skills
- PM2 configuration for 24/7 operation
- Complete audit logging system
- All success criteria verified