# Hackathon-0 Silver Tier - Setup Guide

This guide walks you through setting up the Silver Tier Functional Assistant.

## Prerequisites

- ✅ Bronze Tier fully operational
- ✅ Python 3.14.2 installed
- ✅ Node.js v24.12.0 installed
- ✅ PM2 installed
- ✅ Gmail account
- ✅ WhatsApp account (optional)

## Phase 1: Gmail OAuth2 Setup

### Step 1: Create Google Cloud Project

1. Go to https://console.cloud.google.com/
2. Create a new project: "AI Employee Vault"
3. Enable Gmail API:
   - Go to "APIs & Services" > "Library"
   - Search for "Gmail API"
   - Click "Enable"

### Step 2: Create OAuth2 Credentials

1. Go to "APIs & Services" > "Credentials"
2. Configure OAuth consent screen:
   - User Type: External
   - App name: AI Employee Vault
   - Add your email as test user
3. Create credentials:
   - Click "Create Credentials" > "OAuth client ID"
   - Application type: **Desktop app**
   - Name: Gmail Watcher
   - Download credentials

### Step 3: Install Credentials

1. Save downloaded file as `.credentials/gmail_credentials.json`
2. Run authentication:
   ```bash
   python src/auth/gmail_auth.py
   ```
3. Browser will open for authorization
4. Sign in and grant permissions
5. Token saved to `.credentials/gmail_token.json`

### Step 4: Test Gmail Watcher

```bash
python src/watchers/gmail_watcher.py
```

Send a test email with IMPORTANT label to verify detection.

## Phase 2: WhatsApp Setup (Optional)

### Step 1: Install Playwright

```bash
pip install playwright
playwright install chromium
```

### Step 2: Configure Contacts

Edit `contact_whitelist.json`:

```json
{
  "emails": ["john@example.com"],
  "whatsapp": ["John Doe", "Jane Smith"]
}
```

### Step 3: Test WhatsApp Watcher

```bash
python src/watchers/whatsapp_watcher.py
```

Scan QR code on first run. Browser will stay open.

## Phase 3: MCP Email Server Setup

### Step 1: Install Dependencies

```bash
cd .claude/mcp/email_server
npm install
```

### Step 2: Test MCP Server

```bash
node index.js
```

Server should start without errors.

### Step 3: Configure Claude Code

MCP configuration is already in `.claude/mcp_config.json`.

Claude Code will automatically discover the email server.

## Phase 4: Start All Services

### Start with PM2

```bash
pm2 start ecosystem.config.js
```

### Check Status

```bash
pm2 status
```

You should see:
- ✅ filesystem-watcher (online)
- ✅ gmail-watcher (online)
- ✅ whatsapp-watcher (online)
- ✅ orchestrator (online)
- ✅ approval-handler (online)

### View Logs

```bash
pm2 logs gmail-watcher
pm2 logs whatsapp-watcher
pm2 logs approval-handler
```

## Phase 5: Test End-to-End

### Test 1: Gmail Detection

1. Send email to yourself with IMPORTANT label
2. Wait 60 seconds
3. Check `Needs_Action/` for `EMAIL_*.md` file
4. Verify action file created

### Test 2: Email Reply (Whitelisted)

1. Add sender to `contact_whitelist.json` emails array
2. Process email with Claude
3. Claude drafts reply
4. Email sent via MCP

### Test 3: Email Reply (Unknown Sender)

1. Process email from unknown sender
2. Claude creates approval file in `Pending_Approval/`
3. Review and move to `Approved/`
4. Email sent after approval

### Test 4: Multi-Step Plan

1. Create complex task (e.g., "Onboard new client John Doe")
2. Claude creates plan in `Plans/`
3. Review plan
4. Approve if needed
5. Claude executes steps sequentially

## Phase 6: Verify Dashboard

Open `Dashboard.md` and verify:

- ✅ All 3 watchers show "Online"
- ✅ Platform breakdown shows counts
- ✅ Active plans count is accurate
- ✅ Recent activity shows all sources

## Troubleshooting

### Gmail Watcher Not Starting

- Check `.credentials/gmail_token.json` exists
- Run `python src/auth/gmail_auth.py` to re-authenticate
- Check Gmail API is enabled in Google Cloud Console

### WhatsApp Watcher Session Expired

- Delete `.whatsapp_context/` directory
- Restart watcher
- Scan QR code again

### MCP Server Not Found

- Check `.claude/mcp_config.json` exists
- Verify Node.js dependencies installed
- Test server manually: `node .claude/mcp/email_server/index.js`

### Approval Handler Not Processing

- Check `Approved/` and `Rejected/` folders exist
- Verify approval files have correct format
- Check approval-handler logs: `pm2 logs approval-handler`

## Success Criteria

All Silver Tier success criteria should pass:

- ✅ SC-001: Gmail detection within 60s
- ✅ SC-002: WhatsApp detection within 60s
- ✅ SC-003: Email sending via MCP
- ✅ SC-004: WhatsApp reply approval
- ✅ SC-005: Plan creation and execution
- ✅ SC-006: Enhanced dashboard
- ✅ SC-007: HITL for external actions
- ✅ SC-008: Idempotent watchers
- ✅ SC-009: MCP integration
- ✅ SC-010: Bronze compatibility

## Next Steps

Once Silver Tier is operational:

1. Monitor system for 24 hours
2. Add more contacts to whitelist
3. Test various email scenarios
4. Review and optimize polling intervals
5. Plan for Gold Tier features

## Support

- Check `Logs/` for detailed audit trail
- Review `CLAUDE.md` for system architecture
- Check `specs/002-silver-fte-foundation/` for specifications
