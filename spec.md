# Hackathon-0 Bronze Tier: Personal AI Employee Foundation - Specification

## 1. Overview
The Bronze Tier is the foundational level of the Hackathon-0 framework, designed to create a local-first autonomous AI agent using Claude Code and Obsidian vault. This system implements a complete workflow for processing files with human-in-the-loop (HITL) safety mechanisms.

## 2. System Architecture
The system follows a 4-layer architecture:
- **Layer 1 (Senses)**: File System Watcher monitoring file events
- **Layer 2 (Memory/GUI)**: Obsidian Vault for data storage and dashboard
- **Layer 3 (Brain)**: Claude Code for reasoning and decision-making
- **Layer 4 (Hands)**: Not implemented in Bronze (reserved for Silver+)

## 3. Functional Requirements

### FR-001: Vault Structure
The system shall create a standardized vault folder structure:
- `Inbox/` - Manual file drops by user
- `Needs_Action/` - Files created by watchers with status tracking
- `Done/` - Successfully processed files moved here
- `Pending_Approval/` - Sensitive actions requiring human approval
- `Approved/` - Human-approved actions
- `Rejected/` - Human-rejected actions
- `Logs/` - JSON audit trail of all actions

### FR-002: Dashboard Interface
The system shall maintain a `Dashboard.md` file that displays:
- Real-time status (Idle/Working)
- Pending tasks count
- Pending approvals count
- Completed tasks today
- Recent activity log (last 5 actions)

### FR-003: Company Handbook
The system shall maintain a `Company_Handbook.md` file that defines:
- Rules for approval requirements (HITL)
- Guidelines for unknown file types
- Tone and behavior specifications for the AI
- Thresholds for sensitive actions

### FR-004: File System Watcher
The system shall implement an event-driven Python watcher that:
- Monitors the `Inbox/` folder continuously
- Creates action files in `Needs_Action/` when new files appear
- Validates file types and rejects executables (.exe, .bat, .sh, .cmd)
- Implements idempotent startup to prevent duplicate processing on restart
- Extracts metadata from detected files

### FR-005: Orchestrator
The system shall implement a polling orchestrator that:
- Checks `Needs_Action/` folder every 60 seconds
- Ensures Claude Code is not already running before triggering
- Processes files in chronological order (oldest first)
- Handles errors and implements retry logic (max 3 attempts)
- Updates the dashboard after processing

### FR-006: Claude Code Integration
The system shall integrate Claude Code to:
- Read the `Company_Handbook.md` for rules
- Process action files from `Needs_Action/`
- Follow defined agent skills for procedures
- Move processed files to `Done/` or create approval requests
- Update `Dashboard.md` with processing results

### FR-007: Agent Skills Framework
The system shall implement an agent skills framework with:
- `.claude/skills/` directory for procedure definitions
- At minimum: process_document.md, update_dashboard.md, create_approval_request.md
- Skills defined as markdown files with step-by-step procedures
- Ability to add new behavior by creating new skill files only

### FR-008: HITL Safety Mechanisms
The system shall implement human-in-the-loop safety for:
- Payments over thresholds defined in Company_Handbook.md
- Emails to unknown contacts
- File deletion operations
- Creation of approval files in Pending_Approval/ folder
- Waiting for human decision before proceeding

### FR-009: Audit Logging
The system shall maintain complete audit logging with:
- JSON logs in `Logs/YYYY-MM-DD.json` format
- 100% action recording requirement (SC-004)
- UUID for each log entry
- Timestamp, action type, source file, result, approval status, and skill used

### FR-010: Process Management
The system shall use PM2 for process management:
- Auto-restart if scripts crash (within 60 seconds)
- Survive computer reboots
- Show status of all running processes
- Ensure 24/7 operation of watcher and orchestrator

### FR-011: Security Validation
The system shall validate file types and reject potentially harmful files:
- Block executables (.exe, .bat, .sh, .cmd) with rejection files
- Allow all other file types for processing
- Implement proper file type checking before processing

### FR-012: Crash Recovery
The system shall implement crash recovery with:
- PM2 auto-restart within 60 seconds (per spec FR-012)
- Preservation of processing state
- Continuation of workflow after recovery

## 4. Success Criteria (SC-001 to SC-007)

### SC-001: File Detection
File dropped in Inbox/ → appears in Needs_Action/ within 60 seconds

### SC-002: Claude Processing
File in Needs_Action/ → processed and moved to Done/ within 2 minutes

### SC-003: Sensitive Action Handling
Sensitive action → flagged and placed in Pending_Approval/ folder

### SC-004: Audit Completeness
100% of actions recorded in JSON logs (no exceptions)

### SC-005: Crash Recovery
Crashed processes restarted within 60 seconds by PM2

### SC-006: Dashboard Activity
Dashboard shows 24-hour activity without requiring other files

### SC-007: Skill Addition
Adding new skill requires only new .md file (no code changes)

## 5. Technical Requirements
- Python 3.13+ for watcher and orchestrator scripts
- Claude Code v2.1.42+ for AI processing
- Node.js v24+ for PM2 process management
- uv for Python package management
- WSL2 with Ubuntu 24.04 for Windows compatibility
- Obsidian v1.10.6+ for vault interface
- Git for version control

## 6. Key Entities
- **Vault**: The main folder containing the entire system
- **Action File**: Markdown files created in Needs_Action/ describing tasks for Claude
- **Approval File**: Files requiring human decision in Pending_Approval/
- **Skill**: Procedure definition in .claude/skills/ directory
- **Dashboard**: Real-time status view in Dashboard.md
- **Handbook**: Rulebook for Claude in Company_Handbook.md

## 7. Out of Scope
- Gmail Watcher (Silver Tier)
- WhatsApp Watcher (Silver Tier)
- MCP Email Server (Silver Tier)
- Autonomous decision making (Gold Tier)
- Cloud sync (Platinum Tier)
- Multi-device access (Platinum Tier)

## 8. Implementation Approach
The system will be implemented using the SpecKit Plus framework with the following phases:
1. Analysis of requirements
2. Specification generation
3. Architecture planning
4. Implementation of all components
5. Verification and testing

This specification provides the complete foundation for implementing the Bronze Tier of the Hackathon-0 framework with all required components, safety mechanisms, and success criteria.