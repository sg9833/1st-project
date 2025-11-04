# 🚀 Finance Tracker - Running the Application

## TL;DR - Quick Answer

**NO, you CANNOT just right-click and open index.html in a browser!**

This is a **full-stack Spring Boot application** with:
- ☕ **Java backend** (Spring Boot)
- 🗄️ **MySQL database**
- 🌐 **Frontend** (HTML/CSS/JS)

**You MUST run the Spring Boot server first!**

---

## 🎯 Two Ways to Run

### Option 1: Use the Start Script (Easiest)

#### Mac/Linux:
```bash
cd "/Users/garinesaiajay/Downloads/Rawgul/1st project"
./start.sh
```

#### Windows:
```cmd
cd "C:\path\to\1st project"
start.bat
```

### Option 2: Manual Command

```bash
cd "/Users/garinesaiajay/Downloads/Rawgul/1st project"
./mvnw spring-boot:run
```

Then open: **http://localhost:8080**

---

## 📋 Prerequisites Checklist

Before running, make sure you have:

- [ ] ☕ **Java 17+** installed
  ```bash
  java -version
  # Should show: java version "17.x.x" or higher
  ```

- [ ] 🗄️ **MySQL running** on port 3306
  ```bash
  # Test MySQL connection
  mysql -u root -p
  ```

- [ ] 📁 **Database created**
  ```sql
  CREATE DATABASE finance_tracker;
  ```

- [ ] ⚙️ **Configuration updated** in `application.properties`
  ```properties
  spring.datasource.username=your_username
  spring.datasource.password=your_password
  ```

---

## 🔄 Complete Workflow

```
1. Start MySQL
   ↓
2. Create database (finance_tracker)
   ↓
3. Configure application.properties
   ↓
4. Run: ./mvnw spring-boot:run
   ↓
5. Wait for "Started Application" message
   ↓
6. Open browser: http://localhost:8080
   ↓
7. Sign up → Login → Use application
```

---

## ❌ Common Mistakes

### ❌ Wrong: Opening HTML directly
```
✗ Right-click index.html → Open with Browser
✗ Double-click index.html
✗ File > Open > index.html
```

**Result**: 
- No data loads
- Login fails
- APIs return errors
- Console shows CORS errors

### ✅ Correct: Run Spring Boot server
```bash
./mvnw spring-boot:run
# Then open: http://localhost:8080
```

**Result**:
- ✓ Backend APIs available
- ✓ Database connection works
- ✓ Authentication works
- ✓ All features functional

---

## 🖥️ What Happens When You Run

```
Terminal Output:
  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::               (v3.2.0)

INFO: Starting Application...
INFO: Started Application in 5.234 seconds
INFO: Application is running at http://localhost:8080
```

**You'll see**:
- Spring Boot banner
- Database connection logs
- "Started Application" message
- Port 8080 is now serving your app

---

## 📱 Available Pages

Once the server is running, access:

| Page | URL | Description |
|------|-----|-------------|
| 🏠 Home | http://localhost:8080 | Landing page |
| 🔐 Login | http://localhost:8080/login.html | User login |
| 📝 Sign Up | http://localhost:8080/sign-up.html | Registration |
| 🎫 Tickets | http://localhost:8080/tickets.html | Support tickets with search |
| 📁 Files | http://localhost:8080/file-upload.html | File manager |
| 🆘 Support | http://localhost:8080/support.html | Create ticket |
| 👤 Profile | http://localhost:8080/profile.html | User profile |
| 👨‍💼 Admin | http://localhost:8080/admin-panel.html | Admin panel |

---

## 🐛 Troubleshooting

### Problem: Port 8080 already in use

**Solution**:
```bash
# Find and kill the process
lsof -ti:8080 | xargs kill -9

# Or change port in application.properties
server.port=8081
```

### Problem: Database connection failed

**Solution**:
```bash
# Make sure MySQL is running
mysql.server start  # Mac
sudo service mysql start  # Linux
# Windows: Start MySQL from Services

# Verify credentials in application.properties
```

### Problem: Maven not found

**Solution**:
```bash
# Use Maven Wrapper (already included)
./mvnw spring-boot:run

# Make it executable if needed
chmod +x mvnw
```

### Problem: Tables not created

**Solution**:
```properties
# In application.properties, change to 'create' for first run
spring.jpa.hibernate.ddl-auto=create

# After first run, change back to 'update'
spring.jpa.hibernate.ddl-auto=update
```

---

## 🎓 Understanding the Architecture

```
┌─────────────────┐
│   Web Browser   │
│ (localhost:8080)│
└────────┬────────┘
         │ HTTP Requests
         │
┌────────▼────────┐
│  Spring Boot    │
│   (Port 8080)   │
│                 │
│  ┌───────────┐  │
│  │Controllers│  │
│  └─────┬─────┘  │
│        │        │
│  ┌─────▼─────┐  │
│  │ Services  │  │
│  └─────┬─────┘  │
│        │        │
│  ┌─────▼─────┐  │
│  │Repository │  │
│  └─────┬─────┘  │
└────────┼────────┘
         │ JDBC
┌────────▼────────┐
│  MySQL Database │
│   (Port 3306)   │
└─────────────────┘
```

**Flow**:
1. Browser sends request to Spring Boot (http://localhost:8080)
2. Spring Boot processes the request (Controllers → Services → Repository)
3. Spring Boot queries MySQL database
4. Database returns data
5. Spring Boot sends response to browser
6. Browser displays the result

---

## 📚 Documentation Files

For more details, see:

- **[HOW_TO_RUN.md](HOW_TO_RUN.md)** - Complete running guide with all methods
- **[README.md](README.md)** - Project overview and features
- **[QUICK_START.md](QUICK_START.md)** - 5-minute setup guide
- **[SEARCH_PAGINATION_README.md](SEARCH_PAGINATION_README.md)** - Search/filter documentation

---

## ✅ Success Checklist

You'll know it's working when:

- [ ] Console shows "Started Application"
- [ ] No error messages in terminal
- [ ] Browser opens http://localhost:8080
- [ ] Homepage loads with navigation
- [ ] Sign up page allows registration
- [ ] Login page authenticates users
- [ ] Dashboard shows after login

---

## 🎉 First Time Setup Summary

```bash
# 1. Install prerequisites
brew install openjdk@17 mysql  # Mac
# Or download from official sites

# 2. Start MySQL
mysql.server start

# 3. Create database
mysql -u root -p
CREATE DATABASE finance_tracker;
EXIT;

# 4. Navigate to project
cd "/Users/garinesaiajay/Downloads/Rawgul/1st project"

# 5. Configure application.properties
# Edit database credentials

# 6. Run application
./start.sh  # Mac/Linux
# OR
start.bat   # Windows
# OR
./mvnw spring-boot:run

# 7. Open browser
open http://localhost:8080

# 8. Create account and login
```

---

## 💡 Key Takeaways

1. **This is NOT a static website** - It's a full-stack application
2. **Backend is required** - Spring Boot provides APIs
3. **Database is required** - MySQL stores all data
4. **Can't open HTML directly** - Must go through server
5. **Default port is 8080** - Access via http://localhost:8080
6. **Use start scripts** - Easiest way to run
7. **Check console logs** - For errors and status

---

## 🆘 Still Having Issues?

1. **Check Java version**: `java -version` (need 17+)
2. **Check MySQL status**: Can you connect with `mysql -u root -p`?
3. **Check port 8080**: Is another app using it?
4. **Check console logs**: Look for error messages
5. **Check configuration**: Are database credentials correct?
6. **Try start script**: Use `./start.sh` or `start.bat`
7. **Read HOW_TO_RUN.md**: Detailed troubleshooting inside

---

**Bottom Line**: Run the Spring Boot server first, then access through http://localhost:8080

**Not**: Open HTML files directly in browser ❌

---

**Happy Coding!** 🚀✨
