# 🚨 Quick Fix: "An unexpected error occurred" During Account Creation

## The Problem
Your client is getting this error when trying to create a new account:
> **"An unexpected error occurred. Please try again later."**

## The Cause
The database is **missing the required user roles**. The application needs these 3 roles:
- `ROLE_USER`
- `ROLE_ADMIN`
- `ROLE_MODERATOR`

Without these roles in the database, users cannot register.

---

## ✅ The Solution (2 Minutes)

Tell your client to run this **one-time fix**:

### Step 1: Open MySQL
```bash
mysql -u root -p
```
(Enter their MySQL password)

### Step 2: Run These Commands
```sql
USE finance_tracker_db;

INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;

SELECT * FROM roles;
```

### Step 3: Verify
They should see this output:
```
+----+----------------+
| id | name           |
+----+----------------+
|  1 | ROLE_USER      |
|  2 | ROLE_ADMIN     |
|  3 | ROLE_MODERATOR |
+----+----------------+
```

### Step 4: Exit MySQL
```sql
exit;
```

### Step 5: Restart the Application
- Stop the current running application (Ctrl + C)
- Run `start.bat` (Windows) or `./start.sh` (Mac/Linux)
- Try creating an account again

---

## 📧 Message Template for Your Client

Copy and send this to your client:

---

**Subject: Fix for Account Creation Error**

Hi [Client Name],

Thanks for reporting the issue! I found the problem - the database is missing some required initial data.

**Quick Fix (takes 2 minutes):**

1. Open your MySQL Command Line (or terminal)
2. Connect to MySQL: `mysql -u root -p` (use your MySQL password)
3. Run these commands:

```sql
USE finance_tracker_db;

INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;
```

4. Exit MySQL: `exit;`
5. Restart the application (stop and run `start.bat` or `start.sh` again)
6. Try creating an account - it should work now!

**What was the problem?**
The application requires three user roles to be present in the database before users can register. This is a one-time setup step.

Let me know if you need any help!

Best regards,  
[Your Name]

---

## 🛡️ Prevent This in Future

### For Future Clients
I've updated the `INSTALLATION_GUIDE.md` with a new **Step 4.5: Initialize Database Roles** that clearly explains this requirement.

All future clients who follow the installation guide will run these commands during setup and won't encounter this issue.

### Files Updated
1. ✅ `INSTALLATION_GUIDE.md` - Added Step 4.5 (Database Roles) for both Windows and macOS
2. ✅ `CLIENT_TROUBLESHOOTING.md` - Complete troubleshooting guide for this and other common issues
3. ✅ `database-schema.sql` - Already contains the role insertion commands

---

## 🔍 Technical Details (For You)

### Root Cause
In `AuthService.java` line 170:
```java
Role userRole = roleRepository.findByName(RoleType.ROLE_USER)
    .orElseThrow(() -> new RuntimeException("Error: Role not found"));
```

When a user registers, the code tries to find `ROLE_USER` in the database. If it doesn't exist, it throws a `RuntimeException`, which gets caught by the `GlobalExceptionHandler` and returned as a generic 500 error with the message "An unexpected error occurred."

### Why It Happens
- The `application.properties` has `spring.jpa.hibernate.ddl-auto=update`
- This creates database **tables** automatically
- But it does **NOT** insert default **data** (like roles)
- Clients assume everything is automatic and skip the data initialization step

### The Fix Applied
- Updated installation guide with prominent "Step 4.5" for database initialization
- Created troubleshooting guide explaining the issue
- Both Windows and macOS sections now include this critical step
- Added warning boxes: "⚠️ CRITICAL" and "⚠️ Don't Skip This!"

---

## 📋 Verification Checklist

When your client confirms the fix worked, they should be able to:
- [ ] Create a new account successfully
- [ ] Receive a success message
- [ ] Log in with the new account
- [ ] No more "unexpected error" messages

If it still doesn't work after following these steps, check:
- [ ] MySQL is running
- [ ] Database password in `application.properties` is correct
- [ ] The roles were actually inserted (run `SELECT * FROM roles;`)
- [ ] Application was restarted after inserting roles
- [ ] Check `logs/application.log` for any other errors
