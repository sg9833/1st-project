# 🏗️ Architecture & Flow Diagrams

## System Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                        Frontend Layer                        │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐   │
│  │ login    │  │ sign-up  │  │  forgot  │  │ support  │   │
│  │ .html    │  │  .html   │  │ password │  │  .html   │   │
│  └────┬─────┘  └────┬─────┘  └────┬─────┘  └────┬─────┘   │
└───────┼─────────────┼─────────────┼─────────────┼──────────┘
        │             │             │             │
        │    HTTP/REST Requests (JSON)            │
        ▼             ▼             ▼             ▼
┌─────────────────────────────────────────────────────────────┐
│                     Controller Layer                         │
│  ┌──────────────┐  ┌─────────────────┐  ┌──────────────┐  │
│  │     Auth     │  │  PasswordReset  │  │   Support    │  │
│  │  Controller  │  │   Controller    │  │  Controller  │  │
│  └──────┬───────┘  └────────┬────────┘  └──────┬───────┘  │
└─────────┼────────────────────┼────────────────────┼─────────┘
          │                    │                    │
          │      Service Layer Calls                │
          ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────────┐
│                      Service Layer                           │
│  ┌──────────────┐  ┌─────────────────┐  ┌──────────────┐  │
│  │     Auth     │  │  PasswordReset  │  │   Support    │  │
│  │   Service    │  │    Service      │  │   Ticket     │  │
│  │              │  │                 │  │   Service    │  │
│  └──────┬───────┘  └────────┬────────┘  └──────┬───────┘  │
└─────────┼────────────────────┼────────────────────┼─────────┘
          │                    │                    │
          │     Repository Layer Access             │
          ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────────┐
│                    Repository Layer (JPA)                    │
│  ┌──────────────┐  ┌─────────────────┐  ┌──────────────┐  │
│  │     User     │  │ PasswordReset   │  │   Support    │  │
│  │  Repository  │  │  TokenRepo      │  │   Ticket     │  │
│  │              │  │                 │  │   Repository │  │
│  └──────┬───────┘  └────────┬────────┘  └──────┬───────┘  │
└─────────┼────────────────────┼────────────────────┼─────────┘
          │                    │                    │
          │         Database Queries (SQL)          │
          ▼                    ▼                    ▼
┌─────────────────────────────────────────────────────────────┐
│                    Database Layer (MySQL)                    │
│  ┌──────────┐  ┌──────────┐  ┌──────────┐  ┌──────────┐  │
│  │  users   │  │  roles   │  │ password │  │ support  │  │
│  │  table   │  │  table   │  │  reset   │  │ tickets  │  │
│  │          │  │          │  │  tokens  │  │  table   │  │
│  └──────────┘  └──────────┘  └──────────┘  └──────────┘  │
└─────────────────────────────────────────────────────────────┘
```

---

## User Authentication Flow

```
┌─────────┐                                          ┌──────────┐
│ Browser │                                          │  Server  │
└────┬────┘                                          └─────┬────┘
     │                                                     │
     │  1. POST /api/auth/signup                          │
     ├────────────────────────────────────────────────────>
     │  { username, email, password, ... }                │
     │                                                     │
     │         2. Validate & Hash Password                │
     │         3. Create User Entity                      │
     │         4. Save to Database                        │
     │                                                     │
     │  5. Response: "User registered successfully"       │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  6. POST /api/auth/login                           │
     ├────────────────────────────────────────────────────>
     │  { username, password }                            │
     │                                                     │
     │         7. Validate Credentials                    │
     │         8. Check Account Status                    │
     │         9. Generate JWT Token                      │
     │         10. Update Last Login                      │
     │                                                     │
     │  11. Response: { token, user details }             │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  12. Store Token in LocalStorage                   │
     │                                                     │
     │  13. GET /api/users (with JWT token)               │
     ├────────────────────────────────────────────────────>
     │  Headers: { Authorization: Bearer <token> }        │
     │                                                     │
     │         14. Validate JWT Token                     │
     │         15. Check User Permissions                 │
     │         16. Fetch User Data                        │
     │                                                     │
     │  17. Response: User data                           │
     <────────────────────────────────────────────────────┤
     │                                                     │
```

---

## Password Reset Flow

```
┌─────────┐                                          ┌──────────┐
│ Browser │                                          │  Server  │
└────┬────┘                                          └─────┬────┘
     │                                                     │
     │  1. POST /api/auth/forgot-password                 │
     ├────────────────────────────────────────────────────>
     │  { email: "user@example.com" }                     │
     │                                                     │
     │         2. Find User by Email                      │
     │         3. Check Rate Limit (max 3/hour)           │
     │         4. Generate Unique Token (UUID)            │
     │         5. Set Expiry (24 hours)                   │
     │         6. Save PasswordResetToken                 │
     │         7. Send Email (TODO: implement)            │
     │                                                     │
     │  8. Response: "Reset link sent"                    │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  9. User clicks email link                         │
     │     → /reset-password?token=abc123                 │
     │                                                     │
     │  10. GET /api/auth/reset-password/validate         │
     ├────────────────────────────────────────────────────>
     │  ?token=abc123                                     │
     │                                                     │
     │         11. Validate Token                         │
     │             - Check exists                         │
     │             - Check not expired                    │
     │             - Check not used                       │
     │                                                     │
     │  12. Response: "Token is valid"                    │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  13. User enters new password                      │
     │                                                     │
     │  14. POST /api/auth/reset-password                 │
     ├────────────────────────────────────────────────────>
     │  { token, newPassword, confirmPassword }           │
     │                                                     │
     │         15. Validate Token Again                   │
     │         16. Validate Passwords Match               │
     │         17. Hash New Password                      │
     │         18. Update User Password                   │
     │         19. Mark Token as Used                     │
     │         20. Reset Failed Login Attempts            │
     │                                                     │
     │  21. Response: "Password reset successful"         │
     <────────────────────────────────────────────────────┤
     │                                                     │
```

---

## Support Ticket Flow

```
┌─────────┐                                          ┌──────────┐
│ Browser │                                          │  Server  │
└────┬────┘                                          └─────┬────┘
     │                                                     │
     │  1. POST /api/support/ticket                       │
     ├────────────────────────────────────────────────────>
     │  { fullname, email, subject, priority, query }     │
     │                                                     │
     │         2. Validate Input                          │
     │         3. Find User by Email (optional)           │
     │         4. Create SupportTicket Entity             │
     │         5. Generate Ticket Number (TKT-xxx)        │
     │         6. Set Status = OPEN                       │
     │         7. Save to Database                        │
     │         8. Send Confirmation Email (TODO)          │
     │                                                     │
     │  9. Response: "Ticket TKT-xxx created"             │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  10. Admin logs in and views tickets               │
     │                                                     │
     │  11. GET /api/support/tickets                      │
     ├────────────────────────────────────────────────────>
     │  Headers: { Authorization: Bearer <admin-token> }  │
     │                                                     │
     │         12. Validate Admin Role                    │
     │         13. Fetch All Tickets                      │
     │                                                     │
     │  14. Response: [ticket1, ticket2, ...]             │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  15. PUT /api/support/ticket/1/assign              │
     ├────────────────────────────────────────────────────>
     │  ?assignee=agent@example.com                       │
     │                                                     │
     │         16. Update Ticket                          │
     │             - Set assignedTo                       │
     │             - Change Status to IN_PROGRESS         │
     │         17. Send Notification (TODO)               │
     │                                                     │
     │  18. Response: "Ticket assigned"                   │
     <────────────────────────────────────────────────────┤
     │                                                     │
     │  19. PUT /api/support/ticket/1/resolve             │
     ├────────────────────────────────────────────────────>
     │  "Issue resolved by fixing XYZ"                    │
     │                                                     │
     │         20. Update Ticket                          │
     │             - Set Status to RESOLVED               │
     │             - Set resolvedDate                     │
     │             - Set resolutionNotes                  │
     │         21. Send Resolution Email (TODO)           │
     │                                                     │
     │  22. Response: "Ticket resolved"                   │
     <────────────────────────────────────────────────────┤
     │                                                     │
```

---

## Database Entity Relationships

```
┌──────────────────────────────────────────────────────────────┐
│                            User                               │
│  ┌────────────────────────────────────────────────────────┐  │
│  │ id (PK)                                                 │  │
│  │ username (unique)                                       │  │
│  │ email (unique)                                          │  │
│  │ password_hash                                           │  │
│  │ first_name, last_name, mobile_number                   │  │
│  │ active, account_locked, failed_login_attempts          │  │
│  │ created_date, updated_date                             │  │
│  └────────────────────────────────────────────────────────┘  │
└────┬────────────────────────┬────────────────────────────┬──┘
     │                        │                            │
     │ Many-to-Many          │ One-to-Many                │ One-to-Many
     │                        │                            │
     ▼                        ▼                            ▼
┌─────────────┐    ┌──────────────────────┐    ┌──────────────────────┐
│    Role     │    │   SupportTicket      │    │ PasswordResetToken   │
├─────────────┤    ├──────────────────────┤    ├──────────────────────┤
│ id (PK)     │    │ id (PK)              │    │ id (PK)              │
│ name        │    │ subject              │    │ token (unique)       │
│             │    │ message              │    │ expiry_date          │
│ Enum:       │    │ status (enum)        │    │ is_used              │
│ - ROLE_USER │    │ priority (enum)      │    │ used_date            │
│ - ROLE_ADMIN│    │ ticket_number        │    │ ip_address           │
│ - MODERATOR │    │ user_id (FK)         │    │ user_agent           │
└─────────────┘    │ created_date         │    │ user_id (FK)         │
                   │ updated_date         │    │ created_date         │
                   └──────────────────────┘    └──────────────────────┘
```

---

## Security Flow (JWT Authentication)

```
┌──────────────────────────────────────────────────────────────┐
│                        Request Cycle                          │
└──────────────────────────────────────────────────────────────┘

1. Client Request
   ↓
   [Authorization: Bearer eyJhbGc...]
   ↓
2. JwtAuthenticationFilter
   ↓
   → Extract JWT Token from Header
   → Validate Token Signature
   → Check Token Expiration
   ↓
3. JwtTokenProvider.validateToken()
   ↓
   → Parse Token
   → Verify Secret Key
   → Check Expiry Date
   ↓
4. Extract Username from Token
   ↓
5. UserDetailsServiceImpl.loadUserByUsername()
   ↓
   → Query Database for User
   → Load User Roles
   ↓
6. Create Authentication Object
   ↓
   → UsernamePasswordAuthenticationToken
   → Set Authorities (Roles)
   ↓
7. Set in SecurityContext
   ↓
8. Check @PreAuthorize Annotations
   ↓
   → hasRole('USER')
   → hasRole('ADMIN')
   ↓
9. Allowed → Execute Controller Method
   Denied → Return 403 Forbidden
   ↓
10. Return Response

─────────────────────────────────────────────────────────────

Public Endpoints (No Token Required):
• POST /api/auth/signup
• POST /api/auth/login
• POST /api/auth/forgot-password
• GET  /api/auth/reset-password/validate
• POST /api/auth/reset-password
• POST /api/support/ticket
• GET  /*.html, *.css, *.js

Protected Endpoints (Token Required):
• GET  /api/users                    [ADMIN]
• GET  /api/users/{id}               [USER, ADMIN]
• DELETE /api/users/{id}             [ADMIN]
• GET  /api/support/tickets          [ADMIN]
• PUT  /api/support/ticket/{id}/*    [ADMIN]
```

---

## Audit Trail Flow

```
┌──────────────────────────────────────────────────────────────┐
│                   JPA Auditing Process                        │
└──────────────────────────────────────────────────────────────┘

Entity Creation:
─────────────────
User creates entity (e.g., new SupportTicket)
   ↓
@PrePersist Lifecycle Callback
   ↓
EntityListeners.AuditingEntityListener
   ↓
Get Current Auditor (AuditorAware)
   ↓
SecurityContextHolder.getContext()
   ↓
If authenticated → username
If not → "system"
   ↓
Automatically Set:
   • created_date = LocalDateTime.now()
   • created_by = username or "system"
   • updated_date = LocalDateTime.now()
   • updated_by = username or "system"
   ↓
Save to Database


Entity Update:
─────────────
User updates entity
   ↓
@PreUpdate Lifecycle Callback
   ↓
Get Current Auditor
   ↓
Automatically Set:
   • updated_date = LocalDateTime.now()
   • updated_by = username or "system"
   ↓
created_date and created_by remain unchanged
   ↓
Save to Database


Example Audit Data:
───────────────────
{
  "id": 1,
  "username": "testuser",
  "email": "test@example.com",
  "created_date": "2025-11-03T10:30:00",
  "created_by": "system",
  "updated_date": "2025-11-03T14:45:00",
  "updated_by": "admin"
}
```

---

## Request/Response Cycle with Validation

```
Client Request
     ↓
Controller Method
     ↓
@Valid Annotation Triggers Validation
     ↓
┌─────────────────────────────────┐
│   Bean Validation               │
│                                 │
│   • @NotBlank checks            │
│   • @Email validation           │
│   • @Size constraints           │
│   • @Pattern regex              │
└─────────────┬───────────────────┘
              │
              ├──> Validation Success
              │         ↓
              │    Service Layer
              │         ↓
              │    Repository Layer
              │         ↓
              │    Database
              │         ↓
              │    Response (200 OK)
              │
              └──> Validation Failure
                        ↓
                   GlobalExceptionHandler
                        ↓
              @ExceptionHandler(MethodArgumentNotValidException)
                        ↓
                   Extract Error Messages
                        ↓
              Response (400 Bad Request)
                   {
                     "username": "Username is required",
                     "email": "Email must be valid"
                   }
```

---

## Scheduled Tasks Flow

```
┌──────────────────────────────────────────────────────────────┐
│                   Scheduled Cleanup Task                      │
└──────────────────────────────────────────────────────────────┘

Application Starts
     ↓
@EnableScheduling
     ↓
ScheduledTasksConfig loaded
     ↓
┌─────────────────────────────────────────────────────────┐
│  @Scheduled(cron = "0 0 2 * * ?")  // Every day at 2 AM │
└─────────────────────────────────────────────────────────┘
     ↓
cleanupExpiredTokens() method executes
     ↓
PasswordResetService.cleanupExpiredTokens()
     ↓
Find tokens where expiry_date < (now - 7 days)
     ↓
Delete expired tokens
     ↓
Log: "Cleaned up N expired tokens"
     ↓
Wait until next scheduled time (tomorrow 2 AM)


Benefits:
─────────
✓ Prevents database bloat
✓ Removes old security tokens
✓ Runs automatically without intervention
✓ Configurable schedule
✓ Logged for audit trail
```

---

## Complete Request Flow Example

```
User Sign Up → Login → Create Support Ticket
───────────────────────────────────────────────

1. POST /api/auth/signup
   ↓
   Validate input → Check unique username/email → Hash password
   ↓
   Create User entity → Save to database → Assign ROLE_USER
   ↓
   Response: "User registered successfully"

2. POST /api/auth/login
   ↓
   Validate credentials → Check account status → Verify password
   ↓
   Generate JWT token → Update last_login → Reset failed attempts
   ↓
   Response: { token, id, username, email, roles }

3. Store Token
   ↓
   localStorage.setItem('token', response.token)

4. POST /api/support/ticket
   ↓
   Headers: { Authorization: Bearer <token> }
   ↓
   JWT Filter validates token → Load user from database
   ↓
   Create ticket → Auto-generate ticket number → Link to user
   ↓
   Save to database → Set audit fields
   ↓
   Response: "Ticket TKT-xxx created"

5. GET /api/support/tickets (Admin only)
   ↓
   Validate JWT → Check role (ROLE_ADMIN)
   ↓
   Fetch all tickets from database
   ↓
   Response: [...tickets]
```

---

## Legend

```
┌────────┐
│ Entity │  = Database Table/JPA Entity
└────────┘

┌────────┐
│ Layer  │  = Application Layer (Controller/Service/Repository)
└────────┘

─────>     = Data Flow Direction

↓          = Sequential Steps

(FK)       = Foreign Key
(PK)       = Primary Key
(unique)   = Unique Constraint
[ROLE]     = Required Role for Authorization
```
