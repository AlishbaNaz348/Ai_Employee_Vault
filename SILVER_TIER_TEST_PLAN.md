# Silver Tier Testing Plan
**Date**: 2026-04-01 08:00 UTC

## Test Status: IN PROGRESS

---

## Pre-Test Checklist ✅

- [x] All PM2 processes running
- [x] MCP dependencies installed
- [x] Gmail OAuth token exists
- [x] Contact whitelist configured
- [x] Unicode issues fixed
- [x] WhatsApp watcher stable

---

## Test 1: Gmail Watcher Detection ⏳

**Objective**: Verify Gmail watcher detects starred emails

**Steps**:
1. Send test email to your Gmail
2. Star the email in Gmail
3. Wait 60 seconds for watcher to poll
4. Check `Needs_Action/` for EMAIL_*.md file
5. Verify action file has correct frontmatter

**Expected Result**:
- Action file created: `EMAIL_[message_id].md`
- Frontmatter contains: status, from, subject
- Email body/snippet included

**Status**: ⏳ PENDING (requires manual email send)

---

## Test 2: WhatsApp Watcher Detection ⏳

**Objective**: Verify WhatsApp watcher detects messages from whitelisted contacts

**Steps**:
1. Send WhatsApp message from "Shamsa" or "Ifra"
2. Wait 60 seconds for watcher to poll
3. Check `Needs_Action/` for WA_*.md file
4. Verify action file has correct frontmatter

**Expected Result**:
- Action file created: `WA_[contact]_[timestamp].md`
- Frontmatter contains: status, source, contact
- Message text included

**Status**: ⏳ PENDING (requires manual WhatsApp message)

---

## Test 3: Orchestrator Processing ⏳

**Objective**: Verify orchestrator picks up and processes action files

**Steps**:
1. Wait for action file from Test 1 or 2
2. Monitor orchestrator logs: `pm2 logs orchestrator`
3. Verify Claude Code is triggered
4. Check if action file moves to `Done/` or creates approval

**Expected Result**:
- Orchestrator detects action file within 60s
- Claude Code processes the task
- Action file moved to appropriate folder
- Dashboard updated

**Status**: ⏳ PENDING (depends on Test 1/2)

---

## Test 4: Approval Workflow ⏳

**Objective**: Verify HITL approval for unknown contacts

**Steps**:
1. Send email from unknown contact (not in whitelist)
2. Wait for Gmail watcher to detect
3. Verify approval file created in `Pending_Approval/`
4. Move approval file to `Approved/`
5. Verify approval handler triggers action

**Expected Result**:
- Approval file created with risk_level
- Approval handler detects approval within 60s
- Action executed after approval
- Audit log updated

**Status**: ⏳ PENDING (requires unknown contact email)

---

## Test 5: MCP Email Server (Manual) ⏳

**Objective**: Verify MCP server can send emails

**Steps**:
1. Test MCP server is detected: Check if tools are available
2. Manually test send_email tool
3. Verify email sends successfully
4. Check Gmail sent folder

**Expected Result**:
- MCP server responds to tool calls
- Email sends without errors
- Email appears in Gmail sent folder

**Status**: ⏳ PENDING (requires MCP integration test)

---

## Test 6: Dashboard Updates ⏳

**Objective**: Verify dashboard shows real-time status

**Steps**:
1. Check `Dashboard.md` before tests
2. Run Tests 1-4
3. Check `Dashboard.md` after each test
4. Verify watcher status, pending tasks, recent activity

**Expected Result**:
- Dashboard shows all 3 watchers online
- Pending tasks count increases
- Recent activity shows new actions
- Platform breakdown accurate

**Status**: ⏳ PENDING

---

## Test 7: Idempotent Startup ⏳

**Objective**: Verify watchers don't create duplicate action files on restart

**Steps**:
1. Note current action files in `Needs_Action/`
2. Restart all watchers: `pm2 restart all`
3. Wait 2 minutes
4. Verify no duplicate action files created

**Expected Result**:
- No duplicate action files
- State files prevent reprocessing
- All watchers resume normally

**Status**: ⏳ PENDING

---

## Test 8: Audit Logging ⏳

**Objective**: Verify all actions are logged

**Steps**:
1. Check `Logs/2026-04-01.json`
2. Verify entries for all processed actions
3. Check log format and completeness

**Expected Result**:
- JSON log file exists
- All actions logged with timestamp, type, source, result
- No missing entries

**Status**: ⏳ PENDING

---

## Quick Tests (Can Do Now)

### Quick Test A: File System Watcher ✅
**Status**: Already tested (Bronze tier working)

### Quick Test B: State Files
Check state files exist and are valid JSON:
