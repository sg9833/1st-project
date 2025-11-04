# ✅ Pre-Installation Checklist

> **Complete this checklist before installing Finance Tracker to ensure a smooth setup**

---

## 📋 Before You Begin

This checklist will help you prepare your computer for Finance Tracker installation. Go through each section and check off items as you complete them.

**Estimated Time:** 30-60 minutes (first time setup)

---

## 💻 System Requirements

### ✅ Operating System

Check your operating system:

- [ ] **Windows 10 or 11** (64-bit)
- [ ] **macOS 10.14 or higher** (Mojave or later)
- [ ] **Linux** (Ubuntu 20.04+, CentOS 8+, or similar)

**How to check:**
- **Windows:** Press `Win + Pause` or go to Settings > System > About
- **Mac:** Click Apple menu > About This Mac

---

### ✅ Hardware Requirements

Verify your computer meets these minimums:

**Minimum (Basic Usage):**
- [ ] **RAM:** 4 GB or more
- [ ] **Disk Space:** 5 GB free space
- [ ] **Processor:** Dual-core 2.0 GHz or faster

**Recommended (Better Performance):**
- [ ] **RAM:** 8 GB or more
- [ ] **Disk Space:** 10 GB free space
- [ ] **Processor:** Quad-core 2.5 GHz or faster
- [ ] **SSD:** Solid State Drive for better performance

**How to check:**
- **Windows:** Task Manager > Performance tab
- **Mac:** About This Mac > Overview

---

## 🛠️ Required Software

### ✅ Java Development Kit (JDK)

**Required Version:** Java 17 or higher

**Check if already installed:**

**Windows:**
```cmd
java -version
```

**Mac/Linux:**
```bash
java -version
```

**Expected output:**
```
openjdk version "17.0.x" or higher
```

**If not installed:**
- [ ] Download from: https://adoptium.net/
- [ ] Choose: **Latest LTS (Java 17 or 21)**
- [ ] Select: Your operating system (Windows x64, macOS, etc.)
- [ ] Download: **.msi** (Windows) or **.pkg** (Mac) installer

**Installation checklist:**
- [ ] Installer downloaded
- [ ] Installation completed
- [ ] `java -version` command works
- [ ] Version shows 17 or higher

---

### ✅ MySQL Database Server

**Required Version:** MySQL 8.0 or higher

**Check if already installed:**

**Windows:**
```cmd
mysql --version
```

**Mac/Linux:**
```bash
mysql --version
```

**Expected output:**
```
mysql Ver 8.0.x or higher
```

**If not installed:**

**Windows:**
- [ ] Download: https://dev.mysql.com/downloads/installer/
- [ ] Choose: **MySQL Installer for Windows** (larger file)
- [ ] Download complete

**Mac:**
- [ ] Option A: Install via Homebrew: `brew install mysql`
- [ ] Option B: Download .dmg from: https://dev.mysql.com/downloads/mysql/

**Installation checklist:**
- [ ] MySQL Server installed
- [ ] MySQL service is running
- [ ] Root password created and saved securely
- [ ] Can connect to MySQL: `mysql -u root -p`

**📝 Write down your MySQL root password:**
```
MySQL Root Password: _________________________
```
⚠️ **Keep this secure! You'll need it for configuration.**

---

### ✅ Git (Optional but Recommended)

**Purpose:** To clone the repository from GitHub

**Check if already installed:**
```bash
git --version
```

**If not installed:**
- [ ] Download: https://git-scm.com/downloads
- [ ] Install with default settings
- [ ] Verify: `git --version` works

**Alternative:** You can download the project as a ZIP file instead.

---

## 🌐 Network Requirements

### ✅ Internet Connection

Required for:
- [ ] **Initial setup:** Downloading Maven dependencies (~200 MB)
- [ ] **Email features:** Sending password reset emails
- [ ] **Updates:** Receiving project updates

**Bandwidth recommendations:**
- Minimum: 1 Mbps
- Recommended: 5 Mbps or faster

---

### ✅ Port Availability

The application uses these ports:

**Port 8080** (Application)
- [ ] Port 8080 is available (not used by another application)

**Port 3306** (MySQL)
- [ ] Port 3306 is available (default MySQL port)

**How to check (Windows):**
```cmd
netstat -ano | findstr :8080
netstat -ano | findstr :3306
```

**How to check (Mac/Linux):**
```bash
lsof -i :8080
lsof -i :3306
```

**If no output:** ✅ Ports are available  
**If showing output:** ❌ Port is in use (see troubleshooting)

---

## 📧 Email Configuration (Optional)

For password reset functionality, you'll need email credentials.

### ✅ Email Account Setup

If you want password reset features:

- [ ] Have a Gmail account (recommended)
- [ ] 2-Step Verification enabled
- [ ] App Password generated

**How to get Gmail App Password:**
1. Go to: https://myaccount.google.com/security
2. Enable 2-Step Verification (if not already)
3. Go to: https://myaccount.google.com/apppasswords
4. Generate password for "Mail"
5. Save the 16-character password

**📝 Write down your email settings:**
```
Email Address: _________________________
App Password:  _________________________
```

**Alternative email providers:**
- [ ] Outlook/Hotmail (smtp-mail.outlook.com:587)
- [ ] Yahoo (smtp.mail.yahoo.com:587)
- [ ] Custom SMTP server

---

## 📁 File System

### ✅ Project Location

Decide where to install the application:

**Windows examples:**
- `C:\Users\YourName\Documents\finance-tracker`
- `C:\Projects\finance-tracker`
- `D:\Applications\finance-tracker`

**Mac/Linux examples:**
- `/Users/YourName/Documents/finance-tracker`
- `/home/YourName/projects/finance-tracker`
- `~/Development/finance-tracker`

**Checklist:**
- [ ] Location chosen
- [ ] Location has 5+ GB free space
- [ ] Have write permissions to location
- [ ] Path doesn't contain special characters or spaces

**📝 Write down your installation path:**
```
Installation Path: _________________________
```

---

## 🔐 Security Preparation

### ✅ Passwords & Secrets

Prepare strong passwords for:

1. **MySQL Root Password**
   - [ ] Created and saved
   - [ ] At least 12 characters
   - [ ] Mix of uppercase, lowercase, numbers, symbols

2. **JWT Secret Key**
   - [ ] Will generate during setup
   - [ ] Minimum 32 characters
   - [ ] Random and unpredictable

3. **First Admin Account**
   - [ ] Username decided: _________________
   - [ ] Strong password prepared
   - [ ] Email address ready

---

## 🛡️ Firewall & Antivirus

### ✅ Security Software

Ensure your security software won't block the application:

**Windows Defender / Antivirus:**
- [ ] Will allow Java applications
- [ ] Will allow MySQL connections
- [ ] Won't block port 8080

**Firewall:**
- [ ] Will allow connections on port 8080 (for localhost)
- [ ] Will allow connections on port 3306 (for MySQL)

**If issues arise:**
- Add Java and MySQL to allowed applications
- Create firewall rules for ports 8080 and 3306

---

## 💾 Backup Preparation

### ✅ Backup Strategy

Before installation:

- [ ] Current system backup completed (optional but recommended)
- [ ] Understand where application data will be stored
- [ ] Know how to backup MySQL database later

**Future backup locations:**
```
Database: MySQL data directory
Uploads: finance-tracker/uploads/
Logs: finance-tracker/logs/
Config: finance-tracker/src/main/resources/application.properties
```

---

## 📚 Documentation Access

### ✅ Documentation Ready

Have access to these guides:

- [ ] **CLIENT_SETUP_GUIDE.md** - Quick start guide
- [ ] **INSTALLATION_GUIDE.md** - Detailed instructions
- [ ] **HOW_TO_RUN.md** - Running the application
- [ ] **README.md** - Project overview

**Bookmark for quick access:**
- [ ] GitHub repository URL
- [ ] Local documentation folder

---

## 🧪 Test Environment (Optional)

### ✅ Testing Tools

For testing and development:

**Code Editor (choose one):**
- [ ] Visual Studio Code (https://code.visualstudio.com/)
- [ ] IntelliJ IDEA (https://www.jetbrains.com/idea/)
- [ ] Eclipse (https://www.eclipse.org/)
- [ ] Or any text editor (Notepad++, Sublime Text, etc.)

**API Testing (optional):**
- [ ] Postman (https://www.postman.com/)
- [ ] cURL (usually pre-installed)
- [ ] Browser DevTools (F12 in any browser)

**Database Management (optional):**
- [ ] MySQL Workbench (https://dev.mysql.com/downloads/workbench/)
- [ ] DBeaver (https://dbeaver.io/)
- [ ] Command line MySQL client

---

## ⏰ Time Planning

### ✅ Schedule Installation

Plan your installation:

**Estimated times:**
- First-time setup: 60-90 minutes
- Experienced users: 30-45 minutes
- Quick setup (if everything ready): 15-20 minutes

**Best time to install:**
- [ ] When you have uninterrupted time
- [ ] During normal internet hours (for downloads)
- [ ] When you can test thoroughly

**📝 Schedule your installation:**
```
Planned Installation Date: _________________
Planned Installation Time: _________________
```

---

## 📝 Information Gathering

### ✅ System Information

Gather this information before starting:

**Operating System:**
```
OS Name: _________________________
OS Version: _______________________
Architecture: _____________________
```

**Java:**
```
Java Version: _____________________
JAVA_HOME: ________________________
```

**MySQL:**
```
MySQL Version: ____________________
MySQL Port: _______________________ (usually 3306)
Root Password: ____________________ (keep secure!)
```

**Network:**
```
Computer Name: ____________________
Local IP: _________________________
```

---

## ✅ Skills Assessment

### ✅ Required Knowledge

Rate your comfort level (1-5):

**Basic Skills:**
- [ ] Using command line/terminal: ___/5
- [ ] Installing software: ___/5
- [ ] Editing text files: ___/5
- [ ] Following instructions: ___/5

**Technical Skills (optional):**
- [ ] Java programming: ___/5
- [ ] Database management: ___/5
- [ ] Web development: ___/5
- [ ] Git/version control: ___/5

**If mostly 1-2:** Follow CLIENT_SETUP_GUIDE.md step-by-step  
**If mostly 3-4:** You can follow INSTALLATION_GUIDE.md  
**If mostly 4-5:** You can customize and extend the application  

---

## 🎯 Preparation Complete!

### ✅ Final Checklist

Review all requirements:

**System:**
- [ ] Operating system verified
- [ ] Hardware meets requirements
- [ ] Sufficient disk space available

**Software:**
- [ ] Java 17+ installed and working
- [ ] MySQL 8.0+ installed and running
- [ ] Git installed (optional)

**Configuration:**
- [ ] MySQL root password saved
- [ ] Installation path decided
- [ ] Email settings prepared (optional)
- [ ] Ports 8080 and 3306 available

**Documentation:**
- [ ] All guides accessible
- [ ] System information gathered
- [ ] Time scheduled for installation

**Security:**
- [ ] Passwords prepared
- [ ] Firewall configured
- [ ] Backup strategy planned

---

## 🚀 Next Steps

You're ready to install! Choose your path:

### For Beginners:
👉 **Go to:** [CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md)
- Simplified 5-minute setup
- Step-by-step with examples
- Beginner-friendly language

### For Everyone:
👉 **Go to:** [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)
- Complete detailed instructions
- Windows and macOS guides
- Troubleshooting included

### For Developers:
👉 **Go to:** [HOW_TO_RUN.md](HOW_TO_RUN.md)
- Technical details
- Development setup
- IDE configuration

---

## 📞 Need Help?

If you're missing something on this checklist:

1. **Software Installation Issues:**
   - Check official software websites
   - Search for installation guides for your OS
   - Ask in technology forums

2. **System Requirements:**
   - Upgrade RAM if possible
   - Free up disk space
   - Update operating system

3. **Technical Questions:**
   - See INSTALLATION_GUIDE.md troubleshooting
   - Create an issue on GitHub
   - Contact support (see README.md)

---

## ✅ Checklist Summary

**Quick Check - Ready to Install?**

- [ ] Java 17+ installed ✅
- [ ] MySQL 8.0+ installed ✅
- [ ] MySQL root password saved ✅
- [ ] 5+ GB free disk space ✅
- [ ] Installation path decided ✅
- [ ] Documentation accessible ✅
- [ ] Time scheduled ✅

**All checked?** 🎉 **You're ready to install Finance Tracker!**

**Missing items?** ⚠️ **Complete the checklist first for best results.**

---

**Ready to begin?** → **[CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md)** or **[INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)**

---

**Version:** 1.0  
**Last Updated:** November 2024  
**Good luck with your installation!** 🚀
