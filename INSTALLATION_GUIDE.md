# 🚀 Installation Guide - Finance Tracker Application

> **Complete step-by-step guide for setting up and running the Finance Tracker application on your local machine.**

Welcome! This guide will help you set up the Finance Tracker application from scratch. Whether you're on **Windows** or **macOS**, this guide has you covered.

---

## 📋 Table of Contents

- [What You're Getting](#-what-youre-getting)
- [System Requirements](#-system-requirements)
- [Installation Steps](#-installation-steps)
  - [Windows Setup](#-windows-setup)
  - [macOS Setup](#-macos-setup)
- [Running the Application](#-running-the-application)
- [First Time Setup](#-first-time-setup)
- [Troubleshooting](#-troubleshooting)
- [Next Steps](#-next-steps)

---

## 🎁 What You're Getting

This is a **production-ready full-stack web application** with:

- ✅ **Modern Frontend**: Responsive HTML5/CSS3/JavaScript interface
- ✅ **Spring Boot Backend**: Enterprise-grade Java backend with REST APIs
- ✅ **MySQL Database**: Reliable data storage
- ✅ **JWT Authentication**: Secure user authentication
- ✅ **Password Recovery**: Email-based password reset
- ✅ **Support System**: Built-in ticket management
- ✅ **Role-Based Access**: Admin and user roles
- ✅ **Production Ready**: Complete with security and validation

**Important**: This is a **server-side application**. You cannot just open HTML files in your browser. The backend server must be running to use the application.

---

## 💻 System Requirements

Before you begin, ensure your computer meets these requirements:

### Minimum Requirements

| Component | Requirement |
|-----------|-------------|
| **Operating System** | Windows 10/11 or macOS 10.14+ |
| **RAM** | 4 GB minimum (8 GB recommended) |
| **Disk Space** | 500 MB for application + 2 GB for dependencies |
| **Internet Connection** | Required for initial setup and email features |

### Required Software

You'll need to install these tools (we'll show you how):

1. **Java Development Kit (JDK)** - Version 17 or higher
2. **MySQL Database Server** - Version 8.0 or higher
3. **Git** (Optional) - For cloning the repository

Don't worry if you don't have these yet! The installation steps below will guide you through installing everything.

---

## 🛠️ Installation Steps

### ⚠️ IMPORTANT: First-Time Setup Required

**Before you begin installation**, you need to configure a few files:

1. **Database Password**: Change in `src/main/resources/application.properties`
2. **JWT Secret**: Set a strong random key (security)
3. **Email Settings**: Configure if you want password reset (optional)

> **💡 Tip**: These are placeholder values in the downloaded code. You MUST change them for the application to work on your machine.

Choose your operating system:

- [Windows Setup](#-windows-setup)
- [macOS Setup](#-macos-setup)

---

## 🪟 Windows Setup

Follow these steps carefully to set up the application on Windows.

### Step 1: Install Java (JDK 17)

**Why?** The application is built with Java and needs the Java Development Kit to run.

1. **Download Java 17**:
   - Visit: https://adoptium.net/
   - Click on **"Download Latest LTS"** (JDK 17)
   - Select: **Windows x64** → **JDK** → **.msi** installer

2. **Install Java**:
   - Run the downloaded `.msi` file
   - Click **Next** through the installer
   - ✅ Check **"Set JAVA_HOME variable"** (Important!)
   - ✅ Check **"Add to PATH"**
   - Click **Install** and wait for completion
   - Click **Finish**

3. **Verify Installation**:
   ```cmd
   # Open Command Prompt (Win + R, type "cmd", press Enter)
   java -version
   ```
   
   **Expected output:**
   ```
   openjdk version "17.0.x" ...
   ```
   
   ✅ If you see this, Java is installed correctly!
   
   ❌ If you get an error, restart your computer and try again.

---

### Step 2: Install MySQL Database

**Why?** The application stores all data (users, transactions, tickets) in a MySQL database.

1. **Download MySQL**:
   - Visit: https://dev.mysql.com/downloads/installer/
   - Download: **MySQL Installer for Windows** (larger "web" installer recommended)

2. **Install MySQL**:
   - Run the installer
   - Choose: **"Developer Default"** (installs server + tools)
   - Click **Next** and **Execute** to download components
   - Click **Next** through until you reach **"Type and Networking"**

3. **Configure MySQL Server**:
   - **Port**: Leave as `3306` (default)
   - Click **Next**
   
4. **Set Root Password**:
   - Choose a strong password for the MySQL root user
   - **⚠️ IMPORTANT**: Remember this password! You'll need it later
   - Example: `MySecure123!`
   - Click **Next**

5. **Windows Service Configuration**:
   - ✅ Check **"Start MySQL Server at System Startup"**
   - Click **Next**, then **Execute**
   - Wait for configuration to complete
   - Click **Finish**

6. **Verify MySQL Installation**:
   ```cmd
   # Open Command Prompt
   mysql -u root -p
   ```
   
   - Enter the password you set earlier
   - You should see: `mysql>`
   - Type `exit;` to quit

   ✅ MySQL is ready!

---

### Step 3: Download the Application

You have two options:

#### Option A: Download ZIP (Easier)

1. On the GitHub repository page, click the green **"Code"** button
2. Select **"Download ZIP"**
3. Extract the ZIP file to a location like:
   ```
   C:\Users\YourName\Documents\finance-tracker
   ```

#### Option B: Clone with Git (Recommended)

1. **Install Git** (if not already installed):
   - Download from: https://git-scm.com/download/win
   - Run installer with default settings

2. **Clone the repository**:
   ```cmd
   cd C:\Users\YourName\Documents
   git clone <repository-url> finance-tracker
   cd finance-tracker
   ```

---

### ⚠️ IMPORTANT: First-Time Cleanup

**The downloaded repository contains placeholder values that MUST be changed!**

#### Quick Checklist:
- [ ] Database password needs to be set to YOUR MySQL password
- [ ] JWT secret needs to be changed (security requirement)
- [ ] Email credentials need your Gmail details (if using password reset)
- [ ] Compiled files (if any) should be deleted

**Don't worry!** Step 4 below will guide you through all necessary changes.

---

### Step 4: Configure the Application

1. **Navigate to the application folder**:
   ```cmd
   cd C:\Users\YourName\Documents\finance-tracker
   ```

2. **Open the configuration file**:
   - Location: `src\main\resources\application.properties`
   - Open with: Notepad, Notepad++, or any text editor

3. **Update Database Settings**:
   
   Find these lines:
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/finance_tracker_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&createDatabaseIfNotExist=true
   spring.datasource.username=root
   spring.datasource.password=SAIAJAY@2005
   ```
   
   Change the password to **your MySQL root password**:
   ```properties
   spring.datasource.password=MySecure123!
   ```
   
   **Note**: The database name is `finance_tracker_db` and will be created automatically.

4. **Update JWT Secret (Important for Production)**:
   
   Find this line:
   ```properties
   jwt.secret=your_jwt_secret_key_change_this_in_production_minimum_256_bits_for_security
   ```
   
   Replace with a strong random secret (at least 32 characters):
   ```properties
   jwt.secret=my-super-secret-jwt-key-12345-abcdefghijklmnop
   ```
   
   💡 **Tip**: Use a password generator to create a secure random string.

5. **Configure Email (Optional - for password reset)**:
   
   If you want password reset functionality:
   
   Find these lines:
   ```properties
   spring.mail.username=your_email@gmail.com
   spring.mail.password=your_app_specific_password
   ```
   
   Update with your Gmail credentials:
   ```properties
   spring.mail.username=youremail@gmail.com
   spring.mail.password=your-app-password
   ```
   
   **Getting Gmail App Password**:
   - Go to: https://myaccount.google.com/security
   - Enable 2-Step Verification (if not already)
   - Search for "App passwords"
   - Generate an app password for "Mail"
   - Use that 16-character password (not your regular Gmail password)

6. **Save the file** (Ctrl + S)

---

### Step 4.5: ⚠️ CRITICAL - Initialize Database Roles

**This step is REQUIRED or account creation will fail!**

The application needs 3 user roles in the database. Without these, users cannot register accounts!

1. **Open MySQL Command Line Client**:
   - Search for "MySQL Command Line Client" in Start Menu
   - OR open Command Prompt and type: `mysql -u root -p`
   - Enter your MySQL root password

2. **Run these commands**:
   
   ```sql
   -- Switch to the application database
   USE finance_tracker_db;
   
   -- Insert the required roles (CRITICAL!)
   INSERT INTO roles (name) VALUES 
       ('ROLE_USER'),
       ('ROLE_ADMIN'),
       ('ROLE_MODERATOR')
   ON DUPLICATE KEY UPDATE name=name;
   ```

3. **Verify the roles were created**:
   
   ```sql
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
   3 rows in set
   ```

4. **Exit MySQL**:
   ```sql
   exit;
   ```

✅ **Database is now ready!**

> **💡 Why is this needed?**  
> When users create an account, the application assigns them the "ROLE_USER" role. If this role doesn't exist in the database, registration will fail with "An unexpected error occurred."

> **⚠️ Don't Skip This!**  
> This is the #1 reason clients report "cannot create account" errors.

---

### Step 5: Build the Application

1. **Open Command Prompt** in the project folder:
   - Navigate to: `C:\Users\YourName\Documents\finance-tracker`
   - Or: Shift + Right-click in folder → "Open Command window here"

2. **Build the application**:
   ```cmd
   mvnw.cmd clean install
   ```
   
   **What's happening?**
   - Maven is downloading all dependencies (first time will take 5-10 minutes)
   - Compiling the Java code
   - Running tests
   - Creating an executable JAR file
   
   ⏳ **Be patient!** First build takes time as Maven downloads libraries.

3. **Look for success message**:
   ```
   [INFO] BUILD SUCCESS
   ```
   
   ✅ If you see this, the build worked!
   
   ❌ If you see errors, check:
   - Java is installed correctly (`java -version`)
   - You're in the correct folder
   - Internet connection is working
   - Jump to [Troubleshooting](#-troubleshooting) section

---

### Step 6: Run the Application

1. **Start the server**:
   ```cmd
   mvnw.cmd spring-boot:run
   ```
   
   Or use the quick-start script:
   ```cmd
   start.bat
   ```

2. **Wait for startup** (30-60 seconds):
   
   You'll see lots of logs. Look for these key messages:
   ```
   Started Application in X.XXX seconds
   ```
   
   ✅ **Server is running!**

3. **Open your browser** and go to:
   ```
   http://localhost:8080
   ```
   
   🎉 **You should see the Finance Tracker homepage!**

---

### Step 7: Stop the Application

When you're done:

1. Go back to the Command Prompt where the app is running
2. Press: **Ctrl + C**
3. Confirm by pressing **Y** if asked
4. The server will shut down gracefully

---

## 🍎 macOS Setup

Follow these steps carefully to set up the application on macOS.

### Step 1: Install Java (JDK 17)

**Why?** The application is built with Java and needs the Java Development Kit to run.

1. **Download Java 17**:
   - Visit: https://adoptium.net/
   - Click on **"Download Latest LTS"** (JDK 17)
   - Select: **macOS** → **aarch64** (M1/M2) or **x64** (Intel) → **.pkg** installer

2. **Install Java**:
   - Open the downloaded `.pkg` file
   - Follow the installation wizard
   - Enter your Mac password when prompted
   - Click **Install**
   - Click **Close** when done

3. **Verify Installation**:
   ```bash
   # Open Terminal (Cmd + Space, type "Terminal")
   java -version
   ```
   
   **Expected output:**
   ```
   openjdk version "17.0.x" ...
   ```
   
   ✅ If you see this, Java is installed correctly!

4. **Set JAVA_HOME** (if needed):
   ```bash
   # Add to ~/.zshrc or ~/.bash_profile
   echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 17)' >> ~/.zshrc
   echo 'export PATH=$JAVA_HOME/bin:$PATH' >> ~/.zshrc
   source ~/.zshrc
   ```

---

### Step 2: Install MySQL Database

**Why?** The application stores all data in a MySQL database.

#### Option A: Using Homebrew (Recommended)

1. **Install Homebrew** (if not already installed):
   ```bash
   /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
   ```

2. **Install MySQL**:
   ```bash
   brew install mysql
   ```

3. **Start MySQL**:
   ```bash
   brew services start mysql
   ```

4. **Secure MySQL Installation**:
   ```bash
   mysql_secure_installation
   ```
   
   - Press **Y** for all questions
   - Set a strong root password (remember this!)
   - Example: `MySecure123!`

#### Option B: Manual Installation

1. **Download MySQL**:
   - Visit: https://dev.mysql.com/downloads/mysql/
   - Select: **macOS** → Download DMG file

2. **Install MySQL**:
   - Open the `.dmg` file
   - Run the installer
   - Choose a strong root password
   - **⚠️ IMPORTANT**: Write down the temporary password if shown

3. **Start MySQL**:
   - Go to: System Preferences → MySQL
   - Click **Start MySQL Server**

4. **Verify MySQL Installation**:
   ```bash
   # Add MySQL to PATH
   echo 'export PATH="/usr/local/mysql/bin:$PATH"' >> ~/.zshrc
   source ~/.zshrc
   
   # Test connection
   mysql -u root -p
   ```
   
   - Enter your root password
   - You should see: `mysql>`
   - Type `exit;` to quit

   ✅ MySQL is ready!

---

### Step 3: Download the Application

You have two options:

#### Option A: Download ZIP

1. On the GitHub repository page, click the green **"Code"** button
2. Select **"Download ZIP"**
3. Extract to a location like:
   ```
   ~/Documents/finance-tracker
   ```

#### Option B: Clone with Git (Recommended)

```bash
cd ~/Documents
git clone <repository-url> finance-tracker
cd finance-tracker
```

---

### Step 4: Configure the Application

1. **Navigate to the application folder**:
   ```bash
   cd ~/Documents/finance-tracker
   ```

2. **Open the configuration file**:
   ```bash
   nano src/main/resources/application.properties
   ```
   
   Or use any text editor:
   ```bash
   open -a TextEdit src/main/resources/application.properties
   ```

3. **Update Database Settings**:
   
   Find these lines:
   ```properties
   spring.datasource.url=jdbc:mysql://localhost:3306/finance_tracker_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true&createDatabaseIfNotExist=true
   spring.datasource.username=root
   spring.datasource.password=SAIAJAY@2005
   ```
   
   Change the password to **your MySQL root password**:
   ```properties
   spring.datasource.password=MySecure123!
   ```

4. **Update JWT Secret** (Important for Production):
   ```properties
   jwt.secret=my-super-secret-jwt-key-12345-abcdefghijklmnop
   ```
   
   💡 Use a strong random string (32+ characters)

5. **Configure Email** (Optional):
   
   For password reset functionality:
   ```properties
   spring.mail.username=youremail@gmail.com
   spring.mail.password=your-app-password
   ```
   
   Get Gmail App Password at: https://myaccount.google.com/security

6. **Save the file** (Ctrl + O, Enter, Ctrl + X if using nano)

---

### Step 4.5: ⚠️ CRITICAL - Initialize Database Roles

**This step is REQUIRED or account creation will fail!**

The application needs 3 user roles in the database. Without these, users cannot register accounts!

1. **Open MySQL from Terminal**:
   ```bash
   mysql -u root -p
   ```
   - Enter your MySQL root password

2. **Run these commands**:
   
   ```sql
   -- Switch to the application database
   USE finance_tracker_db;
   
   -- Insert the required roles (CRITICAL!)
   INSERT INTO roles (name) VALUES 
       ('ROLE_USER'),
       ('ROLE_ADMIN'),
       ('ROLE_MODERATOR')
   ON DUPLICATE KEY UPDATE name=name;
   ```

3. **Verify the roles were created**:
   
   ```sql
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
   3 rows in set
   ```

4. **Exit MySQL**:
   ```sql
   exit;
   ```

✅ **Database is now ready!**

> **💡 Why is this needed?**  
> When users create an account, the application assigns them the "ROLE_USER" role. If this role doesn't exist in the database, registration will fail with "An unexpected error occurred."

> **⚠️ Don't Skip This!**  
> This is the #1 reason clients report "cannot create account" errors.

---

### Step 5: Build the Application

1. **Make the Maven wrapper executable**:
   ```bash
   chmod +x mvnw
   ```

2. **Build the application**:
   ```bash
   ./mvnw clean install
   ```
   
   ⏳ **First build takes 5-10 minutes** as Maven downloads dependencies.

3. **Look for success message**:
   ```
   [INFO] BUILD SUCCESS
   ```
   
   ✅ Build completed successfully!

---

### Step 6: Run the Application

1. **Start the server**:
   ```bash
   ./mvnw spring-boot:run
   ```
   
   Or use the quick-start script:
   ```bash
   chmod +x start.sh
   ./start.sh
   ```

2. **Wait for startup** (30-60 seconds):
   
   Look for:
   ```
   Started Application in X.XXX seconds
   ```
   
   ✅ **Server is running!**

3. **Open your browser** and go to:
   ```
   http://localhost:8080
   ```
   
   🎉 **You should see the Finance Tracker homepage!**

---

### Step 7: Stop the Application

When you're done:

1. Go back to Terminal where the app is running
2. Press: **Ctrl + C**
3. The server will shut down gracefully

---

## 🎯 First Time Setup

Once the application is running, follow these steps:

### 1. Create Your First Account

1. **Go to Sign Up page**:
   ```
   http://localhost:8080/sign-up.html
   ```

2. **Fill in the registration form**:
   - Username: `johndoe`
   - Email: `john@example.com`
   - Password: `SecurePass123!`
   - First Name: `John`
   - Last Name: `Doe`
   - Mobile: `+1234567890` (optional)

3. **Click "Create Account"**

4. **Success!** You'll be redirected to the login page

### 2. Login to Your Account

1. **Go to Login page**:
   ```
   http://localhost:8080/login.html
   ```

2. **Enter credentials**:
   - Username: `johndoe`
   - Password: `SecurePass123!`

3. **Click "Login"**

4. **Success!** You're now logged in and can access the dashboard

### 3. Explore the Application

After logging in, you can access:

- **Dashboard**: View your financial overview
- **Transactions**: Add income and expenses
- **Reports**: Generate financial reports
- **Support**: Create support tickets
- **Profile**: Update your information
- **Settings**: Customize preferences

### 4. Create an Admin User (Optional)

To access admin features:

1. **Login to MySQL**:
   
   **Windows:**
   ```cmd
   mysql -u root -p
   ```
   
   **macOS:**
   ```bash
   mysql -u root -p
   ```

2. **Run these SQL commands**:
   ```sql
   USE finance_tracker_db;
   
   -- Find your user ID
   SELECT id, username, email FROM users WHERE username = 'johndoe';
   
   -- Note the ID (let's say it's 1)
   
   -- Add admin role (assuming your user ID is 1)
   INSERT INTO user_roles (user_id, role_id) 
   SELECT 1, id FROM roles WHERE name = 'ROLE_ADMIN';
   
   EXIT;
   ```

3. **Logout and login again** to activate admin privileges

4. **Access admin panel**:
   ```
   http://localhost:8080/admin-panel.html
   ```

---

## 🔧 Troubleshooting

### Common Issues and Solutions

#### 1. Port 8080 Already in Use

**Error Message:**
```
Web server failed to start. Port 8080 was already in use.
```

**Solution A - Change Port:**

Edit `application.properties`:
```properties
server.port=8081
```

Then access at: `http://localhost:8081`

**Solution B - Kill Process Using Port 8080:**

**Windows:**
```cmd
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

**macOS:**
```bash
lsof -i :8080
kill -9 <PID>
```

---

#### 2. Database Connection Failed

**Error Message:**
```
Unable to connect to database
Communications link failure
```

**Solutions:**

1. **Check if MySQL is running:**
   
   **Windows:**
   - Open Services (Win + R → `services.msc`)
   - Find "MySQL80" service
   - Right-click → Start (if not running)
   
   **macOS:**
   ```bash
   # Homebrew installation
   brew services start mysql
   
   # Manual installation
   sudo /usr/local/mysql/support-files/mysql.server start
   ```

2. **Verify MySQL credentials:**
   - Check username and password in `application.properties`
   - Test connection: `mysql -u root -p`

3. **Check MySQL port:**
   ```sql
   SHOW VARIABLES LIKE 'port';
   ```
   Should show `3306`

---

#### 3. Java Not Found

**Error Message:**
```
'java' is not recognized as an internal or external command
```

**Solution:**

**Windows:**
1. Press Win + X → System
2. Click "Advanced system settings"
3. Click "Environment Variables"
4. Under "System Variables", find "Path"
5. Click "Edit" → "New"
6. Add: `C:\Program Files\Java\jdk-17\bin`
7. Click OK
8. Restart Command Prompt

**macOS:**
```bash
# Add to ~/.zshrc
echo 'export JAVA_HOME=$(/usr/libexec/java_home -v 17)' >> ~/.zshrc
echo 'export PATH=$JAVA_HOME/bin:$PATH' >> ~/.zshrc
source ~/.zshrc
```

---

#### 4. Maven Build Fails

**Error Message:**
```
[ERROR] Failed to execute goal
```

**Solutions:**

1. **Clean Maven cache:**
   
   **Windows:**
   ```cmd
   rmdir /s /q %USERPROFILE%\.m2\repository
   mvnw.cmd clean install
   ```
   
   **macOS:**
   ```bash
   rm -rf ~/.m2/repository
   ./mvnw clean install
   ```

2. **Check internet connection:**
   - Maven needs to download dependencies
   - Try a different network if behind a firewall

3. **Use Maven wrapper:**
   - Always use `mvnw` (Mac/Linux) or `mvnw.cmd` (Windows)
   - Don't need Maven installed separately

---

#### 5. Tables Not Created

**Error Message:**
```
Table 'finance_tracker_db.users' doesn't exist
```

**Solution:**

Edit `application.properties`:

For **first run only**:
```properties
spring.jpa.hibernate.ddl-auto=create
```

After first successful run, change back to:
```properties
spring.jpa.hibernate.ddl-auto=update
```

**⚠️ Warning:** `create` will DROP existing tables! Only use for initial setup.

---

#### 6. Login Fails - JWT Error

**Error Message:**
```
JWT signature does not match
Invalid JWT token
```

**Solution:**

1. **Clear browser cookies:**
   - Press F12 → Application → Cookies
   - Delete all cookies for localhost:8080

2. **Check JWT secret:**
   - Make sure `jwt.secret` in `application.properties` is at least 32 characters
   - Don't change it after users are registered (or they can't login)

3. **Restart the application:**
   ```bash
   # Stop (Ctrl + C) and restart
   ./mvnw spring-boot:run
   ```

---

#### 7. Email Not Sending

**Error Message:**
```
Failed to send email
Authentication failed
```

**Solutions:**

1. **Use App Password (not regular Gmail password):**
   - Go to: https://myaccount.google.com/security
   - Enable 2-Step Verification
   - Generate App Password
   - Use that in `application.properties`

2. **Enable less secure apps** (not recommended):
   - Go to: https://myaccount.google.com/lesssecureapps
   - Turn on (not available if 2FA is enabled)

3. **Check email configuration:**
   ```properties
   spring.mail.host=smtp.gmail.com
   spring.mail.port=587
   spring.mail.username=your-email@gmail.com
   spring.mail.password=your-app-password
   spring.mail.properties.mail.smtp.auth=true
   spring.mail.properties.mail.smtp.starttls.enable=true
   ```

4. **Test with public email services:**
   - Gmail (smtp.gmail.com:587)
   - Outlook (smtp-mail.outlook.com:587)
   - Yahoo (smtp.mail.yahoo.com:587)

---

#### 8. Static Files Not Loading (404)

**Problem:** CSS/JavaScript files not loading, page looks broken

**Solutions:**

1. **Check file locations:**
   ```
   src/main/resources/static/
   ├── login.html
   ├── sign-up.html
   ├── dashboard.html
   ├── login.css
   ├── dashboard.css
   └── script.js
   ```

2. **Rebuild the application:**
   ```bash
   ./mvnw clean package
   ./mvnw spring-boot:run
   ```

3. **Clear browser cache:**
   - Press Ctrl + Shift + Delete
   - Clear cached images and files
   - Or use Incognito/Private mode

4. **Check browser console:**
   - Press F12 → Console
   - Look for 404 errors
   - Verify file paths

---

#### 9. Slow Startup Time

**Problem:** Application takes too long to start

**Solutions:**

1. **Disable unnecessary features:**
   
   Edit `application.properties`:
   ```properties
   # Disable DevTools
   spring.devtools.enabled=false
   
   # Disable SQL logging
   spring.jpa.show-sql=false
   logging.level.org.hibernate=WARN
   ```

2. **Increase JVM heap size:**
   ```bash
   # Windows
   set JAVA_OPTS=-Xmx1024m -Xms512m
   mvnw.cmd spring-boot:run
   
   # macOS
   export JAVA_OPTS="-Xmx1024m -Xms512m"
   ./mvnw spring-boot:run
   ```

3. **Use JAR file directly:**
   ```bash
   java -jar target/web-application-1.0.0.jar
   ```

---

## 🎓 Next Steps

Congratulations! You've successfully installed Finance Tracker. Here's what to do next:

### 1. Learn the Features

Explore the documentation:
- **[README.md](README.md)** - Overview and features
- **[QUICK_START.md](QUICK_START.md)** - Quick reference guide
- **[HOW_TO_RUN.md](HOW_TO_RUN.md)** - Detailed running instructions
- **[REST_API_DOCUMENTATION.md](REST_API_DOCUMENTATION.md)** - API reference

### 2. Customize the Application

**Change Branding:**
- Update logo in `src/main/resources/static/assets/`
- Modify colors in CSS files
- Update application name in `application.properties`

**Add Features:**
- Study the code structure
- Add new controllers for new features
- Create new frontend pages
- Follow the existing patterns

### 3. Deploy to Production

When ready to deploy:

1. **Update Security Settings:**
   ```properties
   # Use strong, random JWT secret
   jwt.secret=<generate-256-bit-random-string>
   
   # Disable auto-schema creation
   spring.jpa.hibernate.ddl-auto=validate
   
   # Use production database
   spring.datasource.url=jdbc:mysql://prod-server:3306/finance_tracker_db
   ```

2. **Build Production JAR:**
   ```bash
   ./mvnw clean package -DskipTests
   ```

3. **Deploy Options:**
   - **Cloud**: AWS, Azure, Google Cloud
   - **Container**: Docker, Kubernetes
   - **Traditional**: Linux server with Nginx
   - **Platform**: Heroku, Railway, Render

4. **Production Checklist:**
   - [ ] Use HTTPS (SSL certificate)
   - [ ] Set up firewall rules
   - [ ] Configure backup strategy
   - [ ] Set up monitoring (logs, metrics)
   - [ ] Use environment variables for secrets
   - [ ] Enable CORS only for your domain
   - [ ] Set up automated backups
   - [ ] Create admin documentation
   - [ ] Test password reset flow
   - [ ] Test all critical features

### 4. Get Support

Need help?

- 📖 **Read Documentation**: Check all `.md` files in the project
- 🐛 **Report Issues**: Create an issue on GitHub
- 💬 **Ask Questions**: Use GitHub Discussions
- 📧 **Email Support**: Contact provided in README.md

### 5. Contribute Back

If you add cool features:
- Create a pull request
- Share your improvements
- Help other users
- Report bugs you find

---

## 📚 Additional Resources

### Official Documentation

- **Spring Boot**: https://spring.io/projects/spring-boot
- **Spring Security**: https://spring.io/projects/spring-security
- **MySQL**: https://dev.mysql.com/doc/
- **Maven**: https://maven.apache.org/guides/

### Useful Tools

- **Postman**: Test REST APIs - https://www.postman.com/
- **MySQL Workbench**: Visual database tool - https://www.mysql.com/products/workbench/
- **IntelliJ IDEA**: Java IDE - https://www.jetbrains.com/idea/
- **VS Code**: Lightweight code editor - https://code.visualstudio.com/

### Learning Resources

- **Spring Boot Guides**: https://spring.io/guides
- **Baeldung**: https://www.baeldung.com/
- **Spring Boot Documentation**: https://docs.spring.io/spring-boot/docs/current/reference/html/

---

## ✅ Installation Checklist

Use this checklist to track your progress:

### Prerequisites
- [ ] Java 17+ installed and verified
- [ ] MySQL 8.0+ installed and running
- [ ] Git installed (optional)
- [ ] Text editor/IDE ready

### Configuration
- [ ] Application downloaded/cloned
- [ ] Database credentials updated in `application.properties`
- [ ] JWT secret changed to strong random string
- [ ] Email settings configured (optional)
- [ ] Configuration file saved

### Build & Run
- [ ] Maven dependencies downloaded
- [ ] Application built successfully
- [ ] Server started without errors
- [ ] Homepage accessible at http://localhost:8080

### First Time Setup
- [ ] User account created and confirmed
- [ ] Login successful
- [ ] Dashboard accessible
- [ ] All features working
- [ ] Admin user created (optional)

### Testing
- [ ] Sign up flow tested
- [ ] Login flow tested
- [ ] Password reset tested (if email configured)
- [ ] Support ticket creation tested
- [ ] File upload tested
- [ ] All pages loading correctly

---

## 🎉 Success!

If you've completed all the steps above, congratulations! You now have a fully functional Finance Tracker application running on your machine.

**What you can do now:**
- ✅ Create user accounts
- ✅ Track income and expenses
- ✅ Manage support tickets
- ✅ Generate reports
- ✅ Upload files
- ✅ Manage users (admin)

**Remember:**
- The server must be running to use the application
- Access via: http://localhost:8080
- Stop with: Ctrl + C in the terminal
- Restart with: `./mvnw spring-boot:run`

---

## 📞 Still Need Help?

If you're still having trouble:

1. **Check the logs**: Look at console output for error messages
2. **Review this guide**: Make sure you didn't skip any steps
3. **Check other documentation**: See HOW_TO_RUN.md for more details
4. **Search online**: Error messages usually have solutions
5. **Ask for help**: Create an issue on GitHub with:
   - Your operating system
   - Error messages (full output)
   - Steps you've already tried
   - Screenshots if applicable

---

**Version**: 1.0  
**Last Updated**: November 2024  
**Author**: Finance Tracker Team

---

**Happy tracking! 💰✨**
