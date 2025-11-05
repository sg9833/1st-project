# 🔧 Client Troubleshooting Guide

## Common Issue: "An unexpected error occurred. Please try again later"

### ❌ Problem
When trying to create an account (sign up), the client gets an error message:
> **"An unexpected error occurred. Please try again later."**

---

## 🔍 Root Cause

This error happens because the **database is missing the required roles table data**. The application needs 3 default roles to be inserted into the database:

1. `ROLE_USER` (for regular users)
2. `ROLE_ADMIN` (for administrators)
3. `ROLE_MODERATOR` (for moderators)

When someone tries to register, the application tries to assign the `ROLE_USER` role, but if these roles don't exist in the database, it throws an error.

---

## ✅ Solution for Client

### Option 1: Run the Complete Database Setup Script (Recommended)

Tell your client to run the complete database setup script that includes the roles:

1. **Open MySQL Command Line or MySQL Workbench**

2. **Run this complete script:**

```sql
-- Create database
CREATE DATABASE IF NOT EXISTS finance_tracker_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE finance_tracker_db;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    mobile_number VARCHAR(15),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    account_locked BOOLEAN NOT NULL DEFAULT FALSE,
    failed_login_attempts INT DEFAULT 0,
    last_login DATETIME,
    created_date DATETIME NOT NULL,
    updated_date DATETIME,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_active_status (active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Roles table
CREATE TABLE IF NOT EXISTS roles (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL UNIQUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- User roles junction table
CREATE TABLE IF NOT EXISTS user_roles (
    user_id BIGINT NOT NULL,
    role_id BIGINT NOT NULL,
    PRIMARY KEY (user_id, role_id),
    CONSTRAINT fk_user_roles_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_user_roles_role FOREIGN KEY (role_id) REFERENCES roles(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Support tickets table
CREATE TABLE IF NOT EXISTS support_tickets (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    subject VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'OPEN',
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    full_name VARCHAR(100),
    contact_email VARCHAR(100),
    ticket_number VARCHAR(50) NOT NULL UNIQUE,
    resolved_date DATETIME,
    resolution_notes TEXT,
    assigned_to VARCHAR(50),
    user_id BIGINT,
    created_date DATETIME NOT NULL,
    updated_date DATETIME,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    INDEX idx_ticket_status (status),
    INDEX idx_ticket_priority (priority),
    INDEX idx_ticket_created_date (created_date),
    INDEX idx_user_id (user_id),
    CONSTRAINT fk_ticket_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Password reset tokens table
CREATE TABLE IF NOT EXISTS password_reset_tokens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    token VARCHAR(255) NOT NULL UNIQUE,
    expiry_date DATETIME NOT NULL,
    is_used BOOLEAN NOT NULL DEFAULT FALSE,
    used_date DATETIME,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    user_id BIGINT NOT NULL,
    created_date DATETIME NOT NULL,
    INDEX idx_token (token),
    INDEX idx_expiry_date (expiry_date),
    INDEX idx_user_id_reset (user_id),
    CONSTRAINT fk_reset_token_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ⚠️ CRITICAL: Insert default roles (THIS IS REQUIRED!)
INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;
```

3. **Verify the roles were inserted:**

```sql
USE finance_tracker_db;
SELECT * FROM roles;
```

You should see:
```
+----+----------------+
| id | name           |
+----+----------------+
|  1 | ROLE_USER      |
|  2 | ROLE_ADMIN     |
|  3 | ROLE_MODERATOR |
+----+----------------+
```

4. **Restart the application**

---

### Option 2: Quick Fix (If Database Already Exists)

If the client already has the database tables but is missing only the roles:

```sql
USE finance_tracker_db;

-- Insert the required roles
INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;
```

Then restart the application.

---

## 🎯 What to Tell Your Client

Send them this message:

---

### 📧 Message to Client:

> **Subject: Fix for Account Creation Error**
>
> Hi [Client Name],
>
> Thanks for reporting the issue! The error you're experiencing ("An unexpected error occurred") is happening because the database is missing some required initial data.
>
> **To fix this:**
>
> 1. Open MySQL Command Line or MySQL Workbench
> 2. Connect to your MySQL server
> 3. Run the complete database setup script from the `database-schema.sql` file in the project
>    - OR simply run this quick fix command:
>
> ```sql
> USE finance_tracker_db;
> 
> INSERT INTO roles (name) VALUES 
>     ('ROLE_USER'),
>     ('ROLE_ADMIN'),
>     ('ROLE_MODERATOR')
> ON DUPLICATE KEY UPDATE name=name;
> ```
>
> 4. Restart the application (stop and run `start.bat` or `start.sh` again)
> 5. Try creating an account again
>
> **Why did this happen?**
> The application requires three user roles (USER, ADMIN, MODERATOR) to be present in the database before users can register. This is a one-time setup that should have been included in the initial database setup.
>
> Let me know if you need any help with this!
>
> Best regards,
> [Your Name]

---

## 🔍 How to Diagnose This Issue

If a client reports the "unexpected error" during signup, check:

### 1. Ask them to check the application logs:

**Windows:** Look in `logs/application.log`  
**macOS/Linux:** Look in `logs/application.log`

Search for lines containing:
- `"Error: Role not found"`
- `"RuntimeException"`
- `"User registration attempt"`

### 2. Ask them to verify their database:

```sql
USE finance_tracker_db;

-- Check if roles table exists
SHOW TABLES LIKE 'roles';

-- Check if roles are present
SELECT * FROM roles;
```

### 3. Expected Output:

```
mysql> SELECT * FROM roles;
+----+----------------+
| id | name           |
+----+----------------+
|  1 | ROLE_USER      |
|  2 | ROLE_ADMIN     |
|  3 | ROLE_MODERATOR |
+----+----------------+
3 rows in set (0.00 sec)
```

If they see **0 rows** or an empty table, that's the problem!

---

## 🛡️ Prevent This Issue

### For You (Repository Owner):

Add this to your `INSTALLATION_GUIDE.md` in the database setup section:

```markdown
⚠️ **CRITICAL STEP**: After creating the database tables, you MUST insert the default roles:

```sql
INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;
```

Without these roles, users won't be able to register accounts!
```

### Alternative Solution: Enable Automatic Table Creation

If you want the application to create tables automatically, update `application.properties`:

```properties
# Change this line:
spring.jpa.hibernate.ddl-auto=update

# To this (only for development/first-time setup):
spring.jpa.hibernate.ddl-auto=create-drop
```

⚠️ **WARNING:** `create-drop` will delete all data when the application stops!

Better option:
```properties
spring.jpa.hibernate.ddl-auto=update
```

Then add a database initialization component in your code.

---

## 📋 Other Possible Causes

If the above solution doesn't work, check these:

### 1. Database Connection Issues
```
Error: Cannot create connection to database
```
**Fix:** Verify MySQL is running and credentials in `application.properties` are correct

### 2. Wrong Database Password
```
Error: Access denied for user 'root'@'localhost'
```
**Fix:** Update password in `application.properties`

### 3. Database Doesn't Exist
```
Error: Unknown database 'finance_tracker_db'
```
**Fix:** Create the database:
```sql
CREATE DATABASE finance_tracker_db;
```

### 4. Port Already in Use
```
Error: Port 8080 is already in use
```
**Fix:** 
- Stop other applications using port 8080
- OR change port in `application.properties`:
```properties
server.port=8081
```

---

## 🆘 Quick Support Checklist

When a client reports account creation errors, ask them:

- [ ] Is MySQL installed and running?
- [ ] Did you create the database (`finance_tracker_db`)?
- [ ] Did you run the complete database setup script?
- [ ] Can you see 3 roles when you run `SELECT * FROM roles;`?
- [ ] Did you update the database password in `application.properties`?
- [ ] Can the application start without errors?
- [ ] What does `logs/application.log` show?

---

## 📞 Additional Support

If the issue persists after trying these solutions, ask the client to:

1. Send the last 50 lines of `logs/application.log`
2. Send screenshot of their MySQL roles table (`SELECT * FROM roles;`)
3. Confirm their MySQL version: `SELECT VERSION();`
4. Confirm their Java version: `java -version`

This will help diagnose any deeper issues.
