# 🚀 Getting Started with Finance Tracker

Welcome! This quick guide will help you get Finance Tracker running on your computer in minutes.

---

## ⚡ Super Quick Start

### Step 1: Check Requirements
- ✅ Java 17 or higher installed
- ✅ MySQL 8.0 or higher running
- ✅ 10 minutes available

**Verify Java:**
```bash
java -version
# Should show version 17 or higher
```

**Verify MySQL:**
```bash
mysql --version
# Should show version 8.0 or higher
```

---

### Step 2: Configure

Open `src/main/resources/application.properties` and change this line:

```properties
spring.datasource.password=SAIAJAY@2005
```

To your MySQL root password:

```properties
spring.datasource.password=your-password-here
```

---

### Step 3: Run

**Windows:**
- Double-click `start.bat`

**macOS/Linux:**
```bash
chmod +x start.sh
./start.sh
```

**Or manually:**
```bash
./mvnw spring-boot:run
```

---

### Step 4: Open Browser

Go to: **http://localhost:8080**

🎉 **That's it!** Create an account and start using Finance Tracker.

---

## 📖 Need More Help?

### Complete Guides Available

**For New Users:**
1. [PRE_INSTALLATION_CHECKLIST.md](PRE_INSTALLATION_CHECKLIST.md) - Check system requirements
2. [CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md) - Quick 5-minute setup
3. [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) - Detailed step-by-step guide

**For Developers:**
1. [HOW_TO_RUN.md](HOW_TO_RUN.md) - Development guide
2. [REST_API_DOCUMENTATION.md](REST_API_DOCUMENTATION.md) - API reference
3. [ARCHITECTURE_DIAGRAMS.md](ARCHITECTURE_DIAGRAMS.md) - System design

**For Overview:**
1. [README.md](README.md) - Project overview
2. [PACKAGE_DOCUMENTATION.md](PACKAGE_DOCUMENTATION.md) - Complete package info

---

## 🆘 Troubleshooting

### Problem: Port 8080 already in use

**Solution:** Change port in `application.properties`:
```properties
server.port=8081
```
Then access at http://localhost:8081

---

### Problem: Cannot connect to database

**Solutions:**
1. Make sure MySQL is running
2. Check password in `application.properties`
3. Verify MySQL is on port 3306

---

### Problem: Java not found

**Solution:**
- Install Java 17 from: https://adoptium.net/
- Restart your terminal/command prompt
- Try again

---

## 📱 First Time Setup

After the application starts:

1. **Create Account** - http://localhost:8080/sign-up.html
2. **Login** - http://localhost:8080/login.html
3. **Explore Dashboard** - Start tracking finances!

---

## 🔧 Development

### Build
```bash
./mvnw clean install
```

### Run
```bash
./mvnw spring-boot:run
```

### Stop
Press `Ctrl + C` in the terminal

---

## 📞 Support

- 📖 **Documentation:** See all `.md` files in the project
- 📧 **Email:** rr2258@srmist.edu.in
- 🐛 **Issues:** Create an issue on GitHub
- 📱 **Phone:** +91 96264 49078

---

## ✅ Quick Checklist

- [ ] Java 17+ installed
- [ ] MySQL 8+ running
- [ ] Password configured in application.properties
- [ ] Application started successfully
- [ ] Browser opened to http://localhost:8080
- [ ] Account created
- [ ] Login successful

---

**Happy tracking!** 💰✨

For complete documentation, see [README.md](README.md)
