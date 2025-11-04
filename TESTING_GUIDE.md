# 🧪 Testing Guide for Transaction Bug Fix

## Quick Test (Recommended)

### Step 1: Open Recovery Tool
1. Open your browser to: `http://localhost:8080/transaction-recovery.html`
2. Click "🔄 Refresh Scan"
3. Check if you see any orphaned transaction keys (especially `financeTracker.transactions.User`)

### Step 2: Recover Lost Transactions (If Applicable)
If you see transactions under the wrong user:
1. Make sure you're logged in (check "Current Authentication Status" section)
2. Click "🔧 Fix Current User's Transactions"
3. This will automatically move transactions from `financeTracker.transactions.User` to your correct username

### Step 3: Verify Transactions
1. Go back to: `http://localhost:8080/index.html`
2. Check if your transactions are now visible
3. Add a new test transaction
4. Log out
5. Log back in
6. ✅ Verify all transactions (including the new one) are still there

---

## Detailed Testing Scenarios

### Scenario 1: Test Transaction Persistence

**Purpose:** Verify transactions persist across login sessions

**Steps:**
```
1. Clear browser cache (Ctrl+Shift+Delete or Cmd+Shift+Delete)
2. Go to http://localhost:8080/login.html
3. Log in with your credentials
4. Go to Dashboard/Transactions
5. Add 3 test transactions:
   - Transaction 1: "Test Income" - $100 - Income
   - Transaction 2: "Test Expense" - $50 - Expense
   - Transaction 3: "Another Income" - $200 - Income
6. Verify balance shows: $250
7. Log out (click Logout button)
8. Log in again with same credentials
9. ✅ VERIFY: All 3 transactions are visible
10. ✅ VERIFY: Balance still shows $250
```

**Expected Result:** All transactions persist across sessions

---

### Scenario 2: Test Multiple Users

**Purpose:** Verify each user has separate transaction storage

**Steps:**
```
1. Log in as User A
2. Add 2 transactions for User A
3. Note the total balance
4. Log out
5. Log in as User B (different account)
6. Add 3 transactions for User B
7. Note the total balance
8. Log out
9. Log in as User A again
10. ✅ VERIFY: Only User A's 2 transactions are visible
11. ✅ VERIFY: User A's balance is correct
12. Log out
13. Log in as User B again
14. ✅ VERIFY: Only User B's 3 transactions are visible
15. ✅ VERIFY: User B's balance is correct
```

**Expected Result:** Each user's transactions are completely separate

---

### Scenario 3: Test Console Logging

**Purpose:** Verify debugging information is available

**Steps:**
```
1. Open browser DevTools (F12 or Right-click → Inspect)
2. Go to Console tab
3. Refresh the page (or log in)
4. Look for initialization logs
```

**Expected Console Output:**
```
=== Finance Tracker Initialization ===
Checking authentication status...
Authenticated user: YourUsername
Loading user-specific transactions...
Loading transactions for user: YourUsername from key: financeTracker.transactions.YourUsername
Loaded X transactions from localStorage
Successfully loaded X transactions for user: YourUsername
=== Initialization Complete ===
```

**What to Look For:**
- ✅ Username is correctly displayed
- ✅ Correct storage key is used
- ✅ Transaction count matches what you see on screen
- ❌ NO errors about missing username
- ❌ NO errors about "User" as default

---

### Scenario 4: Test Recovery Tool

**Purpose:** Verify the recovery tool works correctly

**Steps:**
```
1. Go to http://localhost:8080/transaction-recovery.html
2. In "All Transaction Storage Keys" section:
   - Click "🔄 Refresh Scan"
   - Note all keys that are listed
3. In "View Transactions by User" section:
   - Select your username from dropdown
   - Click "👁️ View Transactions"
   - ✅ VERIFY: All your transactions are listed
4. In "Cleanup Operations" section:
   - Click "🗑️ Clear Empty Transaction Keys"
   - This removes any empty storage keys
5. Click "🔄 Refresh Scan" again
   - ✅ VERIFY: Only keys with transactions remain
```

---

### Scenario 5: Test Username Fallback

**Purpose:** Verify the enhanced username retrieval works

**Steps:**
```
1. Open browser console (F12)
2. Check what's in localStorage:
   > Object.keys(localStorage)
3. You should see multiple places where username is stored:
   - 'username'
   - 'user' (contains JSON with username)
   - 'jwtToken' (contains encoded username)
4. Remove username temporarily:
   > localStorage.removeItem('username')
5. Refresh the page
6. ✅ VERIFY: App still works (retrieves username from 'user' object or JWT)
7. Open console
8. ✅ VERIFY: You see log "Username in storage: YourUsername"
```

**Expected Result:** App recovers username from multiple sources

---

## Browser Console Commands for Debugging

### View All Transaction Keys:
```javascript
Object.keys(localStorage).filter(key => key.startsWith('financeTracker.transactions'))
```

### View Transactions for Current User:
```javascript
const username = localStorage.getItem('username');
const key = `financeTracker.transactions.${username}`;
const data = localStorage.getItem(key);
console.log(JSON.parse(data));
```

### Check Authentication Data:
```javascript
console.log('Token:', localStorage.getItem('jwtToken'));
console.log('Username:', localStorage.getItem('username'));
console.log('User:', JSON.parse(localStorage.getItem('user')));
```

### Manual Transaction Count:
```javascript
const username = localStorage.getItem('username');
const key = `financeTracker.transactions.${username}`;
const transactions = JSON.parse(localStorage.getItem(key) || '[]');
console.log(`Transaction count: ${transactions.length}`);
```

### Find Orphaned Transactions:
```javascript
for (let i = 0; i < localStorage.length; i++) {
    const key = localStorage.key(i);
    if (key.startsWith('financeTracker.transactions')) {
        const data = JSON.parse(localStorage.getItem(key));
        console.log(`${key}: ${data.length} transactions`);
    }
}
```

---

## Troubleshooting

### Issue: Still seeing empty transactions after login

**Solution:**
1. Open http://localhost:8080/transaction-recovery.html
2. Check "All Transaction Storage Keys"
3. Look for orphaned keys (especially `financeTracker.transactions.User`)
4. Click "🔧 Fix Current User's Transactions"

---

### Issue: Transactions not saving

**Solution:**
1. Open browser console (F12)
2. Look for error messages
3. Check if username is properly set:
   ```javascript
   console.log(localStorage.getItem('username'))
   ```
4. If null or undefined, log out and log back in
5. If still issues, clear cache and cookies

---

### Issue: Multiple transaction keys for same user

**Solution:**
1. Open transaction-recovery.html
2. Use "Merge Transactions" feature:
   - Select source user
   - Select destination user (your correct username)
   - Click "🔀 Merge Transactions"
3. Or use "Move Transactions" to merge and delete source

---

## Success Criteria

After applying the fix, you should have:

✅ **Persistence:**
- Transactions persist across logout/login
- No data loss when closing browser
- Each user has separate transaction storage

✅ **Reliability:**
- Username always correctly identified
- No more "User" as default fallback
- Clear error messages if issues occur

✅ **Debugging:**
- Comprehensive console logs
- Recovery tool available
- Easy to diagnose issues

✅ **Recovery:**
- Can recover lost transactions
- Can merge/move transactions between keys
- Can clean up orphaned data

---

## Final Verification Checklist

Before considering the bug fixed, verify:

- [ ] Can log in successfully
- [ ] Can add transactions
- [ ] Transactions show correct balance
- [ ] Can log out
- [ ] Can log back in
- [ ] All transactions still visible after re-login
- [ ] Balance is correct after re-login
- [ ] Console shows correct username
- [ ] No error messages in console
- [ ] Recovery tool shows correct data
- [ ] Multiple users have separate transactions

---

## If Issues Persist

If you still experience problems after following this guide:

1. **Collect Debug Information:**
   - Open browser console (F12)
   - Copy all messages
   - Take screenshot of transaction-recovery.html

2. **Backup Your Data:**
   - Open transaction-recovery.html
   - Use "View Transactions" to see your data
   - Copy and paste transaction data somewhere safe

3. **Check Files:**
   - Verify `script.js` has the updated `getLoggedInUsername()` function
   - Verify `login.html` stores username properly
   - Clear browser cache (Ctrl+Shift+Delete)

4. **Fresh Start (Last Resort):**
   - Export your transactions (if visible)
   - Clear localStorage: `localStorage.clear()`
   - Log in again
   - Manually re-add transactions

---

## Contact Support

If you need help:
1. Provide console logs
2. Provide screenshot of transaction-recovery.html
3. Describe exact steps that cause the issue
4. Mention your username (don't share password!)

---

**Version:** 1.1.0  
**Last Updated:** November 4, 2025  
**Status:** Ready for Testing
