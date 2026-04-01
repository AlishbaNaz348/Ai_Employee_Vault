# Gmail Watcher Testing Guide

**Date**: 2026-03-31
**Purpose**: Verify Gmail watcher works perfectly before proceeding to WhatsApp/MCP

---

## Prerequisites Check

Before testing, verify these are installed:

```bash
# Check Python version (should be 3.14.2)
python --version

# Check if Gmail API packages are installed
pip list | grep google
```

You should see:
- google-auth
- google-auth-oauthlib
- google-auth-httplib2
- google-api-python-client

---

## Step 1: Set Up Google Cloud Project (10 minutes)

### 1.1 Create Project
1. Go to https://console.cloud.google.com/
2. Click "Select a project" → "New Project"
3. Project name: `AI-Employee-Vault`
4. Click "Create"
5. Wait for project creation (30 seconds)

### 1.2 Enable Gmail API
1. In the project, go to "APIs & Services" → "Library"
2. Search for "Gmail API"
3. Click on "Gmail API"
4. Click "Enable" button
5. Wait for API to be enabled

### 1.3 Configure OAuth Consent Screen
1. Go to "APIs & Services" → "OAuth consent screen"
2. Select "External" user type
3. Click "Create"
4. Fill in:
   - App name: `AI Employee Vault`
   - User support email: Your email
   - Developer contact: Your email
5. Click "Save and Continue"
6. Scopes: Click "Add or Remove Scopes"
   - Search for "Gmail API"
   - Select these scopes:
     - `.../auth/gmail.readonly`
     - `.../auth/gmail.send`
     - `.../auth/gmail.modify`
   - Click "Update"
7. Click "Save and Continue"
8. Test users: Click "Add Users"
   - Add your Gmail address
   - Click "Add"
9. Click "Save and Continue"
10. Review and click "Back to Dashboard"

### 1.4 Create OAuth2 Credentials
1. Go to "APIs & Services" → "Credentials"
2. Click "Create Credentials" → "OAuth client ID"
3. Application type: **Desktop app**
4. Name: `Gmail Watcher`
5. Click "Create"
6. Click "Download JSON" (download icon)
7. Save the downloaded file

### 1.5 Install Credentials
1. Rename downloaded file to `gmail_credentials.json`
2. Move it to `.credentials/` folder:
   ```bash
   # Windows
   move Downloads\gmail_credentials.json .credentials\gmail_credentials.json

   # Or manually copy to: AI_Employee_Vault\.credentials\gmail_credentials.json
   ```

---

## Step 2: Test OAuth2 Authentication (5 minutes)

### 2.1 Run Authentication Script
```bash
python src/auth/gmail_auth.py
```

### 2.2 Expected Output
You should see:
```
Gmail OAuth2 Authentication Test
==================================================
Starting OAuth2 authentication flow...
A browser window will open for authorization.
```

### 2.3 Browser Authorization
1. Browser opens automatically
2. Select your Google account
3. You'll see warning: "Google hasn't verified this app"
   - Click "Advanced"
   - Click "Go to AI Employee Vault (unsafe)"
4. Review permissions:
   - Read, compose, send, and permanently delete all your email from Gmail
   - Click "Continue"
5. You'll see: "The authentication flow has completed"

### 2.4 Verify Success
Terminal should show:
```
Authentication successful!
Token saved to: .credentials\gmail_token.json

✓ Authentication successful!
Credentials valid for: your-email@gmail.com
✓ Credentials validated!
```

### 2.5 Verify Files Created
```bash
ls -la .credentials/
```

You should see:
- `gmail_credentials.json` (your OAuth client)
- `gmail_token.json` (access token - created by script)
- `README.md`

---

## Step 3: Prepare Test Email (2 minutes)

### 3.1 Send Test Email to Yourself
1. Open Gmail in browser
2. Compose new email
3. To: Your own email address
4. Subject: `Test Gmail Watcher - Urgent`
5. Body: `This is a test email to verify the Gmail watcher is working correctly.`
6. **IMPORTANT**: Before sending, mark as IMPORTANT
   - Click the "!" icon (Mark as important)
   - Icon should turn yellow
7. Send email

### 3.2 Mark Email as Unread
1. Open the email you just sent
2. Click "More" (three dots)
3. Click "Mark as unread"
4. Verify email shows as unread in inbox

### 3.3 Verify IMPORTANT Label
1. In Gmail, check the email has:
   - Yellow arrow (→) or exclamation mark
   - "Important" label visible
2. If not marked as important:
   - Click the email
   - Click the "!" icon to mark as important

---

## Step 4: Test Gmail Watcher (5 minutes)

### 4.1 Start Gmail Watcher
```bash
python src/watchers/gmail_watcher.py
```

### 4.2 Expected Startup Output
You should see:
```
============================================================
Gmail Watcher for Hackathon-0 Silver Tier
============================================================
Authenticating with Gmail API...
✓ Gmail authentication successful
Idempotent startup: Marking existing emails as seen...
Found 1 existing unread important emails
✓ Marked 1 emails as seen

Monitoring Gmail for unread IMPORTANT emails...
Creating action files in: C:\Users\HP\AI_Employee_Vault\Needs_Action
Polling interval: 60 seconds

Press Ctrl+C to stop
```

### 4.3 Verify State File Created
Open another terminal and check:
```bash
cat .gmail_state.json
```

You should see:
```json
{
  "last_message_id": "...",
  "processed_ids": ["..."]
}
```

### 4.4 Test New Email Detection
**Keep the watcher running**, then:

1. Send another test email to yourself:
   - Subject: `Test 2 - New Email Detection`
   - Body: `Testing if watcher detects new emails`
   - Mark as IMPORTANT (yellow arrow)
   - Send

2. Wait up to 60 seconds

3. Watch the watcher terminal output

### 4.5 Expected Detection Output
Within 60 seconds, you should see:
```
[2026-03-31 05:30:00] Found 1 new email(s)
  - From: Your Name <your-email@gmail.com>
    Subject: Test 2 - New Email Detection
✓ Created action file: EMAIL_your_email_at_gmail_com_1234567890.md
```

---

## Step 5: Verify Action File Created (2 minutes)

### 5.1 Check Needs_Action Folder
```bash
ls -la Needs_Action/
```

You should see a new file:
```
EMAIL_your_email_at_gmail_com_1234567890.md
```

### 5.2 Verify Action File Content
```bash
cat Needs_Action/EMAIL_*.md
```

Expected content:
```markdown
---
status: pending
source: gmail
sender: Your Name <your-email@gmail.com>
subject: Test 2 - New Email Detection
message_id: <gmail-message-id>
detected_at: 2026-03-31T05:30:00
---

# Action Required: Process Email from Your Name <your-email@gmail.com>

A new important email has been received.

**From**: Your Name <your-email@gmail.com>
**Subject**: Test 2 - New Email Detection
**Date**: Mon, 31 Mar 2026 05:29:00 +0000

## Email Preview

Testing if watcher detects new emails

## Full Email Body

Testing if watcher detects new emails

---

Please process according to Company_Handbook rules.
```

---

## Step 6: Test Idempotent Startup (3 minutes)

### 6.1 Stop the Watcher
In the watcher terminal, press `Ctrl+C`

You should see:
```
Stopping Gmail watcher...
Gmail watcher stopped.
```

### 6.2 Restart the Watcher
```bash
python src/watchers/gmail_watcher.py
```

### 6.3 Verify No Duplicates
Expected output:
```
Idempotent startup: Marking existing emails as seen...
Found 1 existing unread important emails
✓ Marked 1 emails as seen
```

**IMPORTANT**: Check `Needs_Action/` folder:
```bash
ls -la Needs_Action/EMAIL_*.md
```

You should see **ONLY ONE** action file (not duplicates).

If you see duplicates, the idempotent startup is NOT working correctly.

---

## Step 7: Test Token Refresh (Optional - 2 minutes)

### 7.1 Check Token Expiry
```bash
cat .credentials/gmail_token.json
```

Look for `"expiry"` field - token expires in 1 hour.

### 7.2 Simulate Token Refresh
The watcher automatically refreshes expired tokens. To test:

1. Keep watcher running for 1+ hour, OR
2. Manually edit token expiry to past date (advanced)

Expected behavior:
```
Refreshing expired token...
Token refreshed successfully
```

---

## Step 8: Test Error Handling (2 minutes)

### 8.1 Test Network Failure
1. Disconnect internet
2. Wait 60 seconds (next poll)
3. Expected output:
   ```
   Error fetching emails: [Network error]
   Retrying in 60 seconds...
   ```
4. Reconnect internet
5. Watcher should recover automatically

### 8.2 Test Invalid Credentials
1. Stop watcher
2. Rename token file:
   ```bash
   mv .credentials/gmail_token.json .credentials/gmail_token.json.bak
   ```
3. Start watcher
4. Expected: Re-authentication flow starts
5. Restore token:
   ```bash
   mv .credentials/gmail_token.json.bak .credentials/gmail_token.json
   ```

---

## ✅ Success Criteria Checklist

Mark each as complete:

- [ ] OAuth2 authentication successful
- [ ] Token file created (`.credentials/gmail_token.json`)
- [ ] Watcher starts without errors
- [ ] State file created (`.gmail_state.json`)
- [ ] Idempotent startup works (no duplicates on restart)
- [ ] New email detected within 60 seconds
- [ ] Action file created in `Needs_Action/`
- [ ] Action file has correct frontmatter format
- [ ] Action file contains email body
- [ ] Restart doesn't create duplicate action files
- [ ] Token refresh works (if tested)
- [ ] Error handling works (if tested)

---

## 🐛 Troubleshooting

### Problem: "ERROR: Gmail credentials file not found!"
**Solution**:
- Verify `gmail_credentials.json` exists in `.credentials/` folder
- Check filename is exactly `gmail_credentials.json` (not `client_secret_...json`)

### Problem: "Error: invalid_grant"
**Solution**:
- Delete `.credentials/gmail_token.json`
- Run `python src/auth/gmail_auth.py` again
- Re-authorize in browser

### Problem: "No emails detected"
**Solution**:
- Verify email is marked as IMPORTANT (yellow arrow)
- Verify email is UNREAD
- Check Gmail filters aren't auto-archiving
- Wait full 60 seconds for next poll

### Problem: "Duplicate action files created"
**Solution**:
- Check `.gmail_state.json` exists and has `processed_ids` array
- Verify watcher has write permissions to state file
- This is a bug - report to developer

### Problem: Browser doesn't open for OAuth
**Solution**:
- Copy the URL from terminal
- Paste in browser manually
- Complete authorization
- Return to terminal

---

## 📊 Test Results Template

Copy this and fill in your results:

```
=== GMAIL WATCHER TEST RESULTS ===
Date: 2026-03-31
Tester: [Your Name]

✅ OAuth2 Setup: PASS / FAIL
✅ Authentication: PASS / FAIL
✅ Watcher Startup: PASS / FAIL
✅ Email Detection: PASS / FAIL (Time: ___ seconds)
✅ Action File Creation: PASS / FAIL
✅ Idempotent Startup: PASS / FAIL
✅ Token Refresh: PASS / FAIL / NOT TESTED
✅ Error Handling: PASS / FAIL / NOT TESTED

Overall: PASS / FAIL

Notes:
-
-
```

---

## 🚀 Next Steps After Gmail Tests Pass

Once all tests pass:

1. **Stop the Gmail watcher** (Ctrl+C)
2. **Document any issues** encountered
3. **Proceed to WhatsApp watcher setup** (if desired)
4. **OR proceed to MCP email server setup**
5. **OR start all services with PM2**

---

## 📞 Support

If you encounter issues:
1. Check `.credentials/README.md` for OAuth setup
2. Check `Logs/` folder for error details
3. Verify Gmail API is enabled in Google Cloud Console
4. Check Gmail API quotas (shouldn't hit limits in testing)

---

**Ready to test?** Start with Step 1! 🚀
