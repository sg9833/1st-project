# Running the Finance Tracker Application

## Quick Start Guide

This is a full-stack application with a **Spring Boot backend** (Java) and a **frontend** (HTML/CSS/JavaScript). You need to run the backend server to access the application properly.

---

## Prerequisites

Before running the application, ensure you have:

1. **Java Development Kit (JDK)** - Version 17 or higher
   - Download from: https://www.oracle.com/java/technologies/downloads/
   - Or use OpenJDK: https://adoptium.net/

2. **Maven** - For building the project
   - Download from: https://maven.apache.org/download.cgi
   - Or use Maven Wrapper (included in project): `./mvnw` (Unix/Mac) or `mvnw.cmd` (Windows)

3. **MySQL Database** - For data storage
   - Download from: https://dev.mysql.com/downloads/mysql/
   - Or use Docker: `docker run -p 3306:3306 --name mysql -e MYSQL_ROOT_PASSWORD=root -d mysql:8.0`

4. **IDE (Optional but Recommended)**
   - IntelliJ IDEA, Eclipse, or VS Code with Java extensions

---

## Method 1: Running from Command Line (Recommended for Testing)

### Step 1: Setup Database

Create a MySQL database for the application:

```bash
# Login to MySQL
mysql -u root -p

# Create database
CREATE DATABASE finance_tracker;

# Create user (optional)
CREATE USER 'financeuser'@'localhost' IDENTIFIED BY 'password123';
GRANT ALL PRIVILEGES ON finance_tracker.* TO 'financeuser'@'localhost';
FLUSH PRIVILEGES;
EXIT;
```

### Step 2: Configure Database Connection

Edit `src/main/resources/application.properties`:

```properties
# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/finance_tracker
spring.datasource.username=root
spring.datasource.password=your_password_here

# Change to 'create' for first run to create tables
spring.jpa.hibernate.ddl-auto=update
```

### Step 3: Navigate to Project Directory

```bash
cd "/Users/garinesaiajay/Downloads/Rawgul/1st project"
```

### Step 4: Build the Project

Using Maven Wrapper (recommended):

```bash
# For Unix/Mac/Linux
./mvnw clean install

# For Windows
mvnw.cmd clean install
```

Or using installed Maven:

```bash
mvn clean install
```

### Step 5: Run the Application

Using Maven Wrapper:

```bash
# For Unix/Mac/Linux
./mvnw spring-boot:run

# For Windows
mvnw.cmd spring-boot:run
```

Or using installed Maven:

```bash
mvn spring-boot:run
```

Or run the JAR file directly:

```bash
java -jar target/finance-tracker-0.0.1-SNAPSHOT.jar
```

### Step 6: Access the Application

Once the server starts (you'll see "Started FinanceTrackerApplication" in the console), open your browser:

```
http://localhost:8080
```

Or directly access specific pages:
- Homepage: http://localhost:8080/index.html
- Login: http://localhost:8080/login.html
- Sign Up: http://localhost:8080/sign-up.html
- Support: http://localhost:8080/support.html

---

## Method 2: Running from IDE (Recommended for Development)

### Using IntelliJ IDEA

1. **Open Project**
   - File → Open → Select the project folder
   - Wait for Maven to download dependencies

2. **Configure Database**
   - Edit `src/main/resources/application.properties`
   - Set your MySQL credentials

3. **Run Application**
   - Find `FinanceTrackerApplication.java` (the main class with `@SpringBootApplication`)
   - Right-click → Run 'FinanceTrackerApplication'
   - Or click the green play button in the toolbar

4. **Access Application**
   - Open browser to http://localhost:8080

### Using Eclipse

1. **Import Project**
   - File → Import → Maven → Existing Maven Projects
   - Browse to project folder → Finish

2. **Configure Database**
   - Edit `application.properties` with your credentials

3. **Run Application**
   - Right-click on project → Run As → Spring Boot App
   - Or find main class → Run As → Java Application

4. **Access Application**
   - Open browser to http://localhost:8080

### Using VS Code

1. **Open Project**
   - File → Open Folder → Select project directory

2. **Install Extensions**
   - Extension Pack for Java
   - Spring Boot Extension Pack

3. **Configure Database**
   - Edit `application.properties`

4. **Run Application**
   - Press F5 or click "Run" in the Spring Boot Dashboard
   - Or use Command Palette (Ctrl+Shift+P) → Spring Boot: Run

5. **Access Application**
   - Open browser to http://localhost:8080

---

## Method 3: Running with Docker (Advanced)

If you have Docker installed, you can containerize the application.

### Step 1: Create Dockerfile (in project root)

```dockerfile
FROM openjdk:17-jdk-slim
WORKDIR /app
COPY target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]
```

### Step 2: Create docker-compose.yml

```yaml
version: '3.8'
services:
  mysql:
    image: mysql:8.0
    environment:
      MYSQL_ROOT_PASSWORD: root
      MYSQL_DATABASE: finance_tracker
    ports:
      - "3306:3306"
    volumes:
      - mysql_data:/var/lib/mysql

  app:
    build: .
    ports:
      - "8080:8080"
    depends_on:
      - mysql
    environment:
      SPRING_DATASOURCE_URL: jdbc:mysql://mysql:3306/finance_tracker
      SPRING_DATASOURCE_USERNAME: root
      SPRING_DATASOURCE_PASSWORD: root

volumes:
  mysql_data:
```

### Step 3: Build and Run

```bash
# Build the application
./mvnw clean package

# Start with Docker Compose
docker-compose up -d

# View logs
docker-compose logs -f

# Stop
docker-compose down
```

---

## Troubleshooting

### Problem 1: Port 8080 Already in Use

**Error:** `Web server failed to start. Port 8080 was already in use.`

**Solution:**

**Option A:** Change the port in `application.properties`:
```properties
server.port=8081
```
Then access at http://localhost:8081

**Option B:** Kill the process using port 8080:
```bash
# Find process on port 8080
# On Mac/Linux:
lsof -i :8080
kill -9 <PID>

# On Windows:
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Problem 2: Database Connection Failed

**Error:** `Unable to connect to database`

**Solution:**
1. Ensure MySQL is running:
   ```bash
   # Mac
   mysql.server start
   
   # Linux
   sudo service mysql start
   
   # Windows
   # Start MySQL from Services or MySQL Workbench
   ```

2. Verify credentials in `application.properties`
3. Check if database exists:
   ```bash
   mysql -u root -p
   SHOW DATABASES;
   ```

### Problem 3: Maven Command Not Found

**Solution:** Use Maven Wrapper instead:
```bash
# Unix/Mac
./mvnw clean install
./mvnw spring-boot:run

# Windows
mvnw.cmd clean install
mvnw.cmd spring-boot:run
```

### Problem 4: JDK Not Found

**Error:** `JAVA_HOME not set`

**Solution:**
```bash
# Check Java version
java -version

# Set JAVA_HOME (add to .bashrc or .zshrc)
# Mac/Linux
export JAVA_HOME=/path/to/jdk
export PATH=$JAVA_HOME/bin:$PATH

# Windows (System Environment Variables)
JAVA_HOME=C:\Program Files\Java\jdk-17
PATH=%JAVA_HOME%\bin;%PATH%
```

### Problem 5: Tables Not Created

**Error:** `Table 'finance_tracker.users' doesn't exist`

**Solution:**
Change in `application.properties`:
```properties
# For first run, use 'create' to create all tables
spring.jpa.hibernate.ddl-auto=create

# After first run, change back to 'update'
spring.jpa.hibernate.ddl-auto=update
```

### Problem 6: CORS Errors in Browser

**Error:** `Access to fetch at ... from origin ... has been blocked by CORS policy`

**Solution:**
The application already has CORS configured (`@CrossOrigin`). If still getting errors:
1. Clear browser cache
2. Try in incognito/private mode
3. Check browser console for specific error

### Problem 7: 404 Not Found for Static Files

**Error:** Static files (HTML, CSS, JS) not loading

**Solution:**
Ensure files are in the correct location:
- HTML files should be in project root or `src/main/resources/static/`
- If in root, Spring Boot automatically serves them
- Check browser console for exact file path errors

---

## First Time Setup Checklist

- [ ] Java 17+ installed (`java -version`)
- [ ] Maven installed or using Maven Wrapper
- [ ] MySQL installed and running
- [ ] Database created (`finance_tracker`)
- [ ] `application.properties` configured with correct credentials
- [ ] Project built successfully (`mvn clean install`)
- [ ] Application running (check console for "Started" message)
- [ ] Browser opened to http://localhost:8080
- [ ] Sign up for a new account
- [ ] Login and test features

---

## Development Workflow

### Making Changes

1. **Frontend Changes** (HTML/CSS/JS)
   - Edit files in project root or `assets/` folder
   - Refresh browser (no restart needed)
   - If files not updating, clear browser cache (Ctrl+F5)

2. **Backend Changes** (Java)
   - Edit Java files in `src/main/java/`
   - Stop application (Ctrl+C)
   - Rebuild: `./mvnw clean install`
   - Restart: `./mvnw spring-boot:run`

3. **Database Changes**
   - For development, use `spring.jpa.hibernate.ddl-auto=update`
   - For production, use `spring.jpa.hibernate.ddl-auto=validate` with proper migrations

### Hot Reload (Optional)

Add Spring Boot DevTools for automatic restart:

```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-devtools</artifactId>
    <scope>runtime</scope>
    <optional>true</optional>
</dependency>
```

---

## Production Deployment

### Build Production JAR

```bash
./mvnw clean package -DskipTests
```

The JAR file will be in `target/finance-tracker-0.0.1-SNAPSHOT.jar`

### Run Production JAR

```bash
java -jar target/finance-tracker-0.0.1-SNAPSHOT.jar \
  --spring.datasource.url=jdbc:mysql://prod-server:3306/finance_tracker \
  --spring.datasource.username=produser \
  --spring.datasource.password=prodpassword
```

### Production Checklist

- [ ] Change `spring.jpa.hibernate.ddl-auto=validate`
- [ ] Use strong database passwords
- [ ] Configure proper JWT secret in `application.properties`
- [ ] Set up SSL/HTTPS
- [ ] Configure reverse proxy (Nginx, Apache)
- [ ] Set up monitoring and logging
- [ ] Regular database backups
- [ ] Set `spring.profiles.active=prod`

---

## Useful Commands

### Maven Commands

```bash
# Clean build
./mvnw clean

# Compile
./mvnw compile

# Run tests
./mvnw test

# Package (create JAR)
./mvnw package

# Clean and package
./mvnw clean package

# Run application
./mvnw spring-boot:run

# Skip tests during build
./mvnw clean package -DskipTests
```

### Database Commands

```bash
# Login to MySQL
mysql -u root -p

# Show databases
SHOW DATABASES;

# Use database
USE finance_tracker;

# Show tables
SHOW TABLES;

# Describe table structure
DESCRIBE users;

# View data
SELECT * FROM users;

# Backup database
mysqldump -u root -p finance_tracker > backup.sql

# Restore database
mysql -u root -p finance_tracker < backup.sql
```

---

## Default Ports

- **Application**: http://localhost:8080
- **MySQL**: localhost:3306
- **H2 Console** (if using H2): http://localhost:8080/h2-console

---

## Testing the Application

### Manual Testing Steps

1. **Start Application**
   ```bash
   ./mvnw spring-boot:run
   ```

2. **Test Homepage**
   - Open http://localhost:8080
   - Should see Finance Tracker homepage

3. **Test Sign Up**
   - Go to http://localhost:8080/sign-up.html
   - Create a new account
   - Should redirect to login

4. **Test Login**
   - Go to http://localhost:8080/login.html
   - Login with created account
   - Should redirect to dashboard

5. **Test Features**
   - Dashboard: View stats
   - Support: Create ticket
   - Admin Panel: Access if admin user
   - File Upload: Upload files
   - Search: Test pagination and filters

### API Testing with cURL

```bash
# Register user
curl -X POST http://localhost:8080/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","email":"test@example.com","password":"Test123!"}'

# Login
curl -X POST http://localhost:8080/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"username":"testuser","password":"Test123!"}'

# Get tickets (with token)
curl -X GET http://localhost:8080/api/tickets/search \
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

---

## Common Questions

### Q: Can I use a different database?

**A:** Yes! Spring Boot supports multiple databases. Change the driver and URL in `application.properties`:

**PostgreSQL:**
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/finance_tracker
spring.datasource.driver-class-name=org.postgresql.Driver
```

**H2 (In-Memory, for testing):**
```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.driver-class-name=org.h2.Driver
spring.h2.console.enabled=true
```

### Q: How do I create an admin user?

**A:** After signing up, manually update the database:

```sql
USE finance_tracker;

-- Find your user
SELECT * FROM users WHERE username = 'yourusername';

-- Add admin role
INSERT INTO user_roles (user_id, roles) VALUES (YOUR_USER_ID, 'ROLE_ADMIN');
```

### Q: How do I change the default port?

**A:** Edit `application.properties`:
```properties
server.port=8081
```

### Q: Can I run frontend and backend separately?

**A:** Not recommended for this setup. Spring Boot serves both. For separate deployment, you'd need to:
1. Move frontend to separate project
2. Configure CORS properly
3. Deploy frontend to static hosting (Netlify, Vercel)
4. Deploy backend separately

---

## Performance Optimization

### For Development

```properties
# Disable unnecessary features
spring.jpa.show-sql=false
spring.jpa.properties.hibernate.format_sql=false
logging.level.org.hibernate=WARN

# Enable caching
spring.cache.type=simple
```

### For Production

```properties
# Connection pooling
spring.datasource.hikari.maximum-pool-size=10
spring.datasource.hikari.minimum-idle=5

# JPA optimizations
spring.jpa.properties.hibernate.jdbc.batch_size=20
spring.jpa.properties.hibernate.order_inserts=true
spring.jpa.properties.hibernate.order_updates=true

# Compression
server.compression.enabled=true
server.compression.mime-types=text/html,text/xml,text/plain,text/css,text/javascript,application/javascript,application/json
```

---

## Summary

**To run the application:**

1. Install Java 17+ and MySQL
2. Create database `finance_tracker`
3. Configure `application.properties` with database credentials
4. Run: `./mvnw spring-boot:run`
5. Open: http://localhost:8080

**You CANNOT just open index.html** because:
- The frontend needs the backend API for data
- Authentication requires JWT tokens from the server
- Database operations happen on the server
- File uploads need the Spring Boot file storage service

---

**Need Help?** Check the console logs when running the application. Most errors are logged with helpful messages.

**Version**: 1.0  
**Last Updated**: November 3, 2025
