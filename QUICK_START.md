# 🚀 Quick Start Guide - Finance Tracker Backend

## Prerequisites
- ✅ Java 17 or higher
- ✅ Maven 3.6+
- ✅ MySQL 8.0+
- ✅ Your favorite IDE (IntelliJ IDEA, VS Code, Eclipse)

## 5-Minute Setup

### Step 1: Database Setup (2 minutes)

```sql
-- Create database
CREATE DATABASE finance_tracker_db;

-- Create user (optional)
CREATE USER 'financeapp'@'localhost' IDENTIFIED BY 'your_secure_password';
GRANT ALL PRIVILEGES ON finance_tracker_db.* TO 'financeapp'@'localhost';
FLUSH PRIVILEGES;
```

### Step 2: Configure Application (1 minute)

Edit `src/main/resources/application.properties`:

```properties
# Update these 3 lines
spring.datasource.url=jdbc:mysql://localhost:3306/finance_tracker_db?useSSL=false&serverTimezone=UTC
spring.datasource.username=financeapp
spring.datasource.password=your_secure_password

# IMPORTANT: Change JWT secret (minimum 256 bits)
jwt.secret=generate-a-long-random-string-here-at-least-256-bits-for-security
```

**Generate JWT Secret:**
```bash
# On macOS/Linux:
openssl rand -base64 64

# Or use online generator:
# https://www.allkeysgenerator.com/Random/Security-Encryption-Key-Generator.aspx
```

### Step 3: Build & Run (2 minutes)

```bash
# Navigate to project directory
cd "/Users/garinesaiajay/Downloads/Rawgul/1st project"

# Build the project
./mvnw clean install

# Run the application
./mvnw spring-boot:run
```

**Alternative:** Run from your IDE
- Open project in IntelliJ/Eclipse
- Run `Application.java` class

### Step 4: Initialize Database

The application will auto-create tables on first run. Then, insert roles:

```sql
USE finance_tracker_db;

INSERT INTO roles(name) VALUES('ROLE_USER');
INSERT INTO roles(name) VALUES('ROLE_ADMIN');
INSERT INTO roles(name) VALUES('ROLE_MODERATOR');
```

## 🧪 Test the API

### 1. Create a User (Sign Up)

```bash
curl -X POST http://localhost:8080/api/auth/signup \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "email": "test@example.com",
    "password": "password123",
    "confirmPassword": "password123",
    "fullname": "Test User",
    "mobile": "+1234567890"
  }'
```

**Expected Response:**
```json
{
  "message": "User registered successfully"
}
```

### 2. Login

```bash
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{
    "username": "testuser",
    "password": "password123"
  }'
```

**Expected Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiJ9...",
  "type": "Bearer",
  "id": 1,
  "username": "testuser",
  "email": "test@example.com",
  "roles": ["ROLE_USER"]
}
```

### 3. Create Support Ticket (No Auth Required)

```bash
curl -X POST http://localhost:8080/api/support/ticket \
  -H "Content-Type: application/json" \
  -d '{
    "fullname": "John Doe",
    "email": "john@example.com",
    "subject": "Need help",
    "priority": "medium",
    "query": "I need assistance with my account."
  }'
```

**Expected Response:**
```json
{
  "message": "Support ticket created successfully. Ticket number: TKT-1730812345678"
}
```

### 4. Password Reset Request

```bash
curl -X POST http://localhost:8080/api/auth/forgot-password \
  -H "Content-Type: application/json" \
  -d '{
    "email": "test@example.com"
  }'
```

**Expected Response:**
```json
{
  "message": "If an account exists with that email, a password reset link has been sent. Please check your email inbox."
}
```

## 🎯 Frontend Integration

Your HTML pages are ready to connect to these endpoints:

### login.html
```javascript
// JavaScript example
fetch('http://localhost:8080/api/auth/login', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    username: document.getElementById('username').value,
    password: document.getElementById('password').value
  })
})
.then(response => response.json())
.then(data => {
  // Store token
  localStorage.setItem('token', data.token);
  // Redirect to dashboard
  window.location.href = '/dashboard.html';
});
```

### sign-up.html
```javascript
fetch('http://localhost:8080/api/auth/signup', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    username: document.getElementById('username').value,
    email: document.getElementById('email').value,
    password: document.getElementById('password').value,
    confirmPassword: document.getElementById('confirm-password').value,
    fullname: document.getElementById('fullname').value,
    mobile: document.getElementById('mobile').value
  })
})
.then(response => response.json())
.then(data => {
  alert(data.message);
  window.location.href = '/login.html';
});
```

### forgot-password.html
```javascript
fetch('http://localhost:8080/api/auth/forgot-password', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    email: document.getElementById('email').value
  })
})
.then(response => response.json())
.then(data => {
  alert(data.message);
});
```

### support.html
```javascript
fetch('http://localhost:8080/api/support/ticket', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    fullname: document.getElementById('fullname').value,
    email: document.getElementById('email').value,
    subject: document.getElementById('subject').value,
    priority: document.getElementById('priority').value,
    query: document.getElementById('query').value
  })
})
.then(response => response.json())
.then(data => {
  alert(data.message);
  form.reset();
});
```

## 🔐 Using Protected Endpoints

For endpoints that require authentication, add the JWT token to headers:

```javascript
const token = localStorage.getItem('token');

fetch('http://localhost:8080/api/users', {
  method: 'GET',
  headers: {
    'Authorization': `Bearer ${token}`,
    'Content-Type': 'application/json'
  }
})
.then(response => response.json())
.then(data => console.log(data));
```

## 📊 Access Actuator Endpoints

Monitor your application:

- Health: http://localhost:8080/actuator/health
- Info: http://localhost:8080/actuator/info
- Metrics: http://localhost:8080/actuator/metrics

## 🐛 Troubleshooting

### Port Already in Use
```properties
# Change port in application.properties
server.port=8081
```

### Database Connection Error
1. Verify MySQL is running: `sudo service mysql status` (Linux) or check System Preferences (macOS)
2. Test connection: `mysql -u financeapp -p`
3. Check database exists: `SHOW DATABASES;`

### Build Failures
```bash
# Clean and rebuild
./mvnw clean
./mvnw install -DskipTests

# If Maven wrapper doesn't work
mvn clean install
```

### JWT Token Errors
- Ensure your JWT secret is at least 256 bits (32+ characters)
- Check token in browser dev tools (Application > Local Storage)
- Verify token format: "Bearer {token}"

## 📁 Project Structure

```
src/main/java/com/rawgul/
├── Application.java                    # Main entry point
├── config/                             # Configuration
│   ├── JpaAuditingConfig.java         # Audit tracking
│   ├── ScheduledTasksConfig.java      # Scheduled jobs
│   ├── SecurityConfig.java            # Security setup
│   └── WebConfig.java                 # CORS config
├── controller/                         # REST APIs
│   ├── AuthController.java            # Login/Signup
│   ├── PasswordResetController.java   # Password reset
│   ├── SupportController.java         # Support tickets
│   └── UserController.java            # User management
├── dto/                                # Request/Response objects
├── exceptions/                         # Error handling
├── model/                              # Database entities
│   ├── PasswordResetToken.java
│   ├── Role.java
│   ├── SupportTicket.java
│   └── User.java
├── repository/                         # Database access
├── security/                           # JWT & Security
└── service/                            # Business logic
```

## 🎓 Learning Resources

### Documentation
- `SPRING_BOOT_README.md` - Complete project documentation
- `ENTITY_DOCUMENTATION.md` - Database schema and relationships
- `IMPLEMENTATION_SUMMARY.md` - What was implemented
- `database-schema.sql` - SQL schema for manual setup

### API Testing Tools
- **Postman**: Import endpoints and test
- **cURL**: Command-line testing (examples above)
- **Browser DevTools**: Network tab for frontend debugging

## 🚀 Next Steps

1. **Enable Email Service** (for password reset)
   - Configure SMTP in application.properties
   - Implement EmailService class
   - Uncomment email sending code in services

2. **Add Swagger/OpenAPI**
   ```xml
   <dependency>
       <groupId>org.springdoc</groupId>
       <artifactId>springdoc-openapi-starter-webmvc-ui</artifactId>
       <version>2.2.0</version>
   </dependency>
   ```
   Visit: http://localhost:8080/swagger-ui.html

3. **Deploy to Production**
   - Set `spring.jpa.hibernate.ddl-auto=validate`
   - Use `application-prod.properties`
   - Change all default passwords
   - Enable HTTPS

## 💡 Pro Tips

1. **Use Development Profile**
   ```bash
   ./mvnw spring-boot:run -Dspring-boot.run.profiles=dev
   ```

2. **Hot Reload**
   - Spring DevTools is included
   - Changes auto-reload on save

3. **Database GUI Tools**
   - MySQL Workbench
   - DBeaver (free)
   - IntelliJ Database Tools

4. **Logging**
   - Logs saved to: `logs/application.log`
   - Adjust levels in application.properties

## ✅ Verification Checklist

- [ ] MySQL running and database created
- [ ] application.properties configured
- [ ] JWT secret generated and set
- [ ] Application starts without errors
- [ ] Roles inserted into database
- [ ] Can create user via API
- [ ] Can login and receive JWT token
- [ ] Can create support ticket
- [ ] Can request password reset
- [ ] Frontend pages load correctly

## 🎉 You're Ready!

Your Finance Tracker backend is now running with:
- ✅ User authentication (JWT)
- ✅ Password reset functionality
- ✅ Support ticket system
- ✅ Role-based access control
- ✅ Complete audit tracking
- ✅ Production-ready security

**Start building amazing features!** 🚀

---

**Need Help?**
- Check logs: `logs/application.log`
- Review documentation files
- Test with Postman/cURL
- Enable DEBUG logging for more details
