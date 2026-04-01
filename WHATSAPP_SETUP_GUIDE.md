# WhatsApp Watcher Setup & Testing Guide

## Prerequisites

1. **Install Playwright** (if not already installed):
```bash
pip install playwright
playwright install chromium
```

2. **Have WhatsApp on your phone** with an active account

---

## Setup Steps

### Step 1: Configure Contact Whitelist

Edit `contact_whitelist.json` and add the WhatsApp contacts you want to monitor:

```json
{
  "emails": [
    "example@gmail.com"
  ],
  "whatsapp": [
    "Contact Name 1",
    "Contact Name 2"
  ]
}
```

**Important**: Use the exact contact names as they appear in WhatsApp Web.

### Step 2: Start WhatsApp Watcher

```bash
pm2 start ecosystem.config.js --only whatsapp-watcher
```

### Step 3: Scan QR Code (First Time Only)

When you start the watcher for the first time:

1. A Chrome browser window will open automatically
2. You'll see a QR code on WhatsApp Web
3. Open WhatsApp on your phone
4. Go to **Settings > Linked Devices**
5. Tap **"Link a Device"**
6. Scan the QR code displayed in the browser
7. Wait for login confirmation

**Note**: The browser window must stay open (it runs in non-headless mode). The session will be saved, so you won't need to scan the QR code again on subsequent runs.

### Step 4: Verify It's Running

```bash
pm2 status
pm2 logs whatsapp-watcher
```

You should see:
```
✓ Browser initialized
✓ Already logged in to WhatsApp Web (or ✓ Successfully logged in)
✓ Marked existing messages as seen for X contact(s)
Monitoring WhatsApp for new messages...
```

---

## Testing

### Test 1: Send a Message from Whitelisted Contact

1. Have someone from your whitelist send you a WhatsApp message
2. Wait up to 60 seconds (poll interval)
3. Check `Needs_Action/` folder:
   ```bash
   ls -lh Needs_Action/
   ```
4. You should see a new file like `WHATSAPP_<hash>.md`

### Test 2: Check Action File Content

```bash
cat Needs_Action/WHATSAPP_*.md
```

Expected format:
```markdown
---
status: pending
from: Contact Name
timestamp: 2026-03-31T18:15:00
---

Message content here
```

### Test 3: Verify Orchestrator Processes It

1. Wait up to 60 seconds for orchestrator to pick it up
2. Check orchestrator logs:
   ```bash
   pm2 logs orchestrator --lines 20
   ```
3. You should see:
   ```
   Processing: WHATSAPP_<hash>.md
   [OK] Successfully processed WHATSAPP_<hash>.md
   ```

### Test 4: Send Message from Non-Whitelisted Contact

1. Have someone NOT in your whitelist send you a message
2. Wait 60 seconds
3. Verify NO action file is created (only whitelisted contacts are monitored)

---

## How It Works

1. **WhatsApp Watcher** polls WhatsApp Web every 60 seconds
2. Checks for new messages from contacts in `contact_whitelist.json`
3. Creates action files in `Needs_Action/` for new messages
4. **Orchestrator** picks up the action files
5. **Claude Code** processes them according to `Company_Handbook.md` rules
6. If reply needed to unknown contact → creates approval request in `Pending_Approval/`
7. If reply approved → uses MCP server to send (future feature)

---

## Troubleshooting

### Browser Won't Open
- Check if Playwright is installed: `playwright --version`
- Reinstall: `playwright install chromium`

### QR Code Timeout
- Restart the watcher: `pm2 restart whatsapp-watcher`
- Make sure you scan within 2 minutes

### No Messages Detected
- Verify contact names match exactly (case-sensitive)
- Check logs: `pm2 logs whatsapp-watcher`
- Verify browser window is still open

### Session Lost
- Delete `.whatsapp_context/` folder
- Restart watcher and scan QR code again

### Watcher Crashes
- Check logs: `pm2 logs whatsapp-watcher --err`
- Verify Playwright is installed correctly
- Check if Chrome/Chromium is installed

---

## Important Notes

1. **Browser Must Stay Open**: WhatsApp watcher runs in non-headless mode (browser visible)
2. **Session Persistence**: Login session is saved in `.whatsapp_context/` folder
3. **Idempotent Startup**: On first run, existing messages are marked as "seen" to prevent duplicates
4. **60-Second Polling**: New messages are detected within 60 seconds
5. **Whitelist Only**: Only messages from whitelisted contacts are processed

---

## File Locations

- **Whitelist**: `contact_whitelist.json`
- **State File**: `.whatsapp_state.json` (tracks last processed messages)
- **Browser Session**: `.whatsapp_context/` (Playwright persistent context)
- **Action Files**: `Needs_Action/WHATSAPP_*.md`
- **Logs**: `pm2 logs whatsapp-watcher`

---

## Next Steps After Testing

Once WhatsApp watcher is working:

1. Test end-to-end flow (message → action file → Claude processing)
2. Test approval workflow for unknown contacts
3. Add more contacts to whitelist as needed
4. Monitor logs for any errors

---

**Last Updated**: 2026-03-31
**Status**: Silver Tier - Fully Implemented
