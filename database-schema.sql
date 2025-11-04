# SQL Schema for Manual Database Setup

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

-- Insert default roles
INSERT INTO roles (name) VALUES 
    ('ROLE_USER'),
    ('ROLE_ADMIN'),
    ('ROLE_MODERATOR')
ON DUPLICATE KEY UPDATE name=name;

-- Create default admin user (password: admin123)
-- Note: This is a BCrypt hash of 'admin123' - change it in production!
INSERT INTO users (
    username, 
    email, 
    password_hash, 
    first_name, 
    last_name, 
    active, 
    created_date
) VALUES (
    'admin',
    'admin@financetracker.com',
    '$2a$10$YourBCryptHashHere', -- Replace with actual BCrypt hash
    'Admin',
    'User',
    TRUE,
    NOW()
) ON DUPLICATE KEY UPDATE username=username;

-- Assign admin role to admin user
INSERT INTO user_roles (user_id, role_id)
SELECT u.id, r.id
FROM users u, roles r
WHERE u.username = 'admin' AND r.name = 'ROLE_ADMIN'
ON DUPLICATE KEY UPDATE user_id=user_id;

-- Grant privileges (if needed)
-- GRANT ALL PRIVILEGES ON finance_tracker_db.* TO 'your_username'@'localhost';
-- FLUSH PRIVILEGES;
```

## Notes:
1. Update the admin password hash with a real BCrypt hash
2. Modify database name, username, and password in application.properties
3. All tables use InnoDB engine for transaction support
4. Foreign keys have appropriate cascade rules
5. Indexes are created for frequently queried columns
