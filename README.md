<div align="center">

# 💰 Finance Tracker
### Production-Ready Full-Stack Finance Management Application

![Java](https://img.shields.io/badge/Java-17-orange?style=flat-square&logo=java)
![Spring Boot](https://img.shields.io/badge/Spring%20Boot-3.2.0-brightgreen?style=flat-square&logo=spring)
![MySQL](https://img.shields.io/badge/MySQL-8.0-blue?style=flat-square&logo=mysql)
![License](https://img.shields.io/badge/License-MIT-yellow?style=flat-square)
![Status](https://img.shields.io/badge/Status-Production%20Ready-success?style=flat-square)

**A comprehensive personal finance tracking application with enterprise-grade security and modern architecture**

[🚀 Quick Start](#-quick-start) • [📖 Documentation](#-complete-documentation) • [✨ Features](#-key-features) • [💻 Installation](#-installation-3-simple-steps) • [🆘 Support](#-support)

---

<img width="960" alt="Finance Tracker Dashboard" src="https://github.com/neeraj542/Personal-Finance-Tracker/assets/114648043/83946993-1e1b-41a8-ad3e-d0598bb9deb7">

</div>

---

## 🎯 About This Project

Finance Tracker is a **complete, production-ready full-stack web application** for managing personal and business finances. Built with modern technologies and following industry best practices, it's perfect for individuals, small businesses, and developers looking to learn or extend a well-architected Spring Boot application.

### 🎁 What's Included?

- ✅ **Complete Application** - Fully functional finance tracking system
- ✅ **15+ Documentation Files** - Comprehensive guides for setup and development
- ✅ **Production Ready** - Enterprise-grade security and architecture
- ✅ **Easy Setup** - Working in 5 minutes with automated scripts
- ✅ **Customizable** - Well-organized code ready for customization
- ✅ **Beginner Friendly** - Detailed guides for Windows & macOS

---

## 📋 Table of Contents

- [Key Features](#-key-features)
- [Technology Stack](#-technology-stack)
- [Quick Start](#-quick-start)
- [Installation](#-installation-3-simple-steps)
- [Complete Documentation](#-complete-documentation)
- [Project Structure](#-project-structure)
- [API Reference](#-api-reference)
- [Security Features](#-security-features)
- [Support](#-support)
- [Contributing](#-contributing)
- [License](#-license)

---

## ✨ Key Features

<table>
<tr>
<td width="50%">

### 🎨 User Features
- 📊 **Financial Dashboard** - Track income, expenses, and balance
- 💰 **Transaction Management** - Categorize and organize finances
- 📈 **Reports & Analytics** - Visualize spending patterns
- 🎯 **Goal Setting** - Set and monitor financial objectives
- � **Responsive Design** - Works on all devices
- 🔐 **Secure Login** - JWT authentication
- 🔑 **Password Recovery** - Email-based reset
- 🆘 **Support System** - Built-in ticket management

</td>
<td width="50%">

### ⚙️ Technical Features
- ✅ **Spring Boot 3.2.0** - Modern Java framework
- ✅ **JWT Authentication** - Secure token-based auth
- ✅ **MySQL Database** - Reliable data storage
- ✅ **Role-Based Access** - USER, ADMIN, MODERATOR
- ✅ **Account Security** - Auto-lockout protection
- ✅ **Email Service** - Password reset & notifications
- ✅ **File Upload** - Secure document storage
- ✅ **RESTful APIs** - 20+ documented endpoints
- ✅ **Audit Logging** - Track all changes
- ✅ **Exception Handling** - Standardized errors

</td>
</tr>
</table>

## 🛠️ Technology Stack

### Frontend
- **HTML5** - Semantic markup
- **CSS3** - Modern styling with animations
- **JavaScript (ES6+)** - Interactive functionality
- **Font Awesome** - Icon library
- **Feather Icons** - Additional icon set

### Backend (NEW!)
- **Java 17** - Programming language
- **Spring Boot 3.2.0** - Application framework
- **Spring Security** - Authentication & authorization
- **Spring Data JPA** - Database access
- **MySQL 8.0** - Database
- **JWT (JJWT 0.12.3)** - Token authentication
- **Lombok** - Boilerplate reduction
- **Maven** - Build tool
- **Hibernate** - ORM framework

## 📁 Project Structure

```
finance-tracker/
├── src/main/java/com/rawgul/          # Backend source code
│   ├── Application.java                # Main entry point
│   ├── config/                         # Configuration classes
│   │   ├── JpaAuditingConfig.java     # Audit tracking
│   │   ├── ScheduledTasksConfig.java  # Scheduled jobs
│   │   ├── SecurityConfig.java        # Security setup
│   │   └── WebConfig.java             # CORS config
│   ├── controller/                     # REST API endpoints
│   │   ├── AuthController.java        # Login/Signup
│   │   ├── PasswordResetController.java
│   │   ├── SupportController.java
│   │   └── UserController.java
│   ├── dto/                            # Data Transfer Objects
│   ├── exceptions/                     # Error handling
│   ├── model/                          # JPA Entities
│   │   ├── User.java
│   │   ├── Role.java
│   │   ├── SupportTicket.java
│   │   └── PasswordResetToken.java
│   ├── repository/                     # Database access
│   ├── security/                       # JWT & Security
│   └── service/                        # Business logic
├── src/main/resources/
│   ├── application.properties          # Main config
│   ├── application-dev.properties      # Dev profile
│   └── application-prod.properties     # Prod profile
├── Frontend Pages/
│   ├── index.html                      # Home page
│   ├── login.html                      # Login page
│   ├── sign-up.html                    # Registration
│   ├── forgot-password.html            # Password reset
│   ├── support.html                    # Support tickets
│   └── assets/                         # Images, icons
├── Documentation/
│   ├── README.md                       # This file
│   ├── QUICK_START.md                  # Setup guide
│   ├── SPRING_BOOT_README.md           # Backend docs
│   ├── ENTITY_DOCUMENTATION.md         # Database docs
│   ├── IMPLEMENTATION_SUMMARY.md       # What was built
│   ├── ARCHITECTURE_DIAGRAMS.md        # Visual diagrams
│   └── database-schema.sql             # SQL schema
├── pom.xml                             # Maven config
└── .gitignore                          # Git ignore rules
```

## 🚀 Quick Start

> **⚠️ IMPORTANT**: This is a **full-stack Spring Boot application**. You must run the backend server - you cannot simply open HTML files in a browser.

### ⚡ For New Users (Recommended)

**Complete beginner-friendly guides available:**

1. **First-time setup?** → [📋 PRE_INSTALLATION_CHECKLIST.md](PRE_INSTALLATION_CHECKLIST.md)
2. **Ready to install?** → [🎯 CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md) 
3. **Need details?** → [📘 INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)

### 🎯 Quick Installation (3 Steps)

**Prerequisites:** Java 17+, MySQL 8.0+

1. **Configure Database** - Edit `src/main/resources/application.properties`:
   ```properties
   spring.datasource.password=your-mysql-password
   ```

2. **Run the Application:**
   - **Windows:** Double-click `start.bat`
   - **Mac/Linux:** Run `./start.sh`

3. **Open Browser:** http://localhost:8080

🎉 **Done!** Create an account and start using the app.

### 💻 Manual Start (Developers)

```bash
# Build
./mvnw clean install

# Run
./mvnw spring-boot:run

# Access
http://localhost:8080
```

### � Need More Help?

- **Complete Guide:** [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md)
- **Quick Reference:** [CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md)
- **All Documentation:** [See below](#-complete-documentation)

## 📚 Complete Documentation

### 🎯 For New Users

| Document | Description | Time |
|----------|-------------|------|
| [PRE_INSTALLATION_CHECKLIST.md](PRE_INSTALLATION_CHECKLIST.md) | Verify system requirements | 5 min |
| [CLIENT_SETUP_GUIDE.md](CLIENT_SETUP_GUIDE.md) | Quick 5-minute setup guide | 10 min |
| [INSTALLATION_GUIDE.md](INSTALLATION_GUIDE.md) | Complete installation (Windows & macOS) | 20 min |
| [PACKAGE_DOCUMENTATION.md](PACKAGE_DOCUMENTATION.md) | Overview of everything included | 10 min |

### 📘 For Developers

| Document | Description | Time |
|----------|-------------|------|
| [HOW_TO_RUN.md](HOW_TO_RUN.md) | Running & development guide | 15 min |
| [REST_API_DOCUMENTATION.md](REST_API_DOCUMENTATION.md) | Complete API reference | 30 min |
| [ENTITY_DOCUMENTATION.md](ENTITY_DOCUMENTATION.md) | Database schema details | 20 min |
| [SPRING_SECURITY_CONFIGURATION.md](SPRING_SECURITY_CONFIGURATION.md) | Security implementation | 25 min |
| [ARCHITECTURE_DIAGRAMS.md](ARCHITECTURE_DIAGRAMS.md) | System architecture visuals | 15 min |

### 🔧 For Customization

| Document | Description | Time |
|----------|-------------|------|
| [EMAIL_SERVICE_README.md](EMAIL_SERVICE_README.md) | Email configuration | 10 min |
| [SEARCH_PAGINATION_README.md](SEARCH_PAGINATION_README.md) | Search & pagination | 15 min |
| [FORM_VALIDATION_DOCUMENTATION.md](FORM_VALIDATION_DOCUMENTATION.md) | Frontend validation | 15 min |

**Total:** 15+ comprehensive documentation files covering every aspect of the application.

## 🔌 API Reference

### 📌 Authentication APIs

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| POST | `/api/auth/signup` | Register new user | ❌ |
| POST | `/api/auth/login` | User login | ❌ |
| POST | `/api/auth/forgot-password` | Request password reset | ❌ |
| GET | `/api/auth/reset-password/validate` | Validate reset token | ❌ |
| POST | `/api/auth/reset-password` | Reset password | ❌ |

### 👥 User Management APIs

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| GET | `/api/users` | Get all users | 🔐 Admin |
| GET | `/api/users/{id}` | Get user by ID | 🔐 User/Admin |
| PUT | `/api/users/{id}` | Update user | 🔐 User/Admin |
| DELETE | `/api/users/{id}` | Delete user | 🔐 Admin |

### 🎫 Support Ticket APIs

| Method | Endpoint | Description | Auth |
|--------|----------|-------------|------|
| POST | `/api/support/ticket` | Create ticket | ❌ |
| GET | `/api/support/ticket/{number}` | Get ticket | ❌ |
| GET | `/api/support/tickets` | Get all tickets | 🔐 Admin |
| PUT | `/api/support/ticket/{id}/assign` | Assign ticket | 🔐 Admin |
| PUT | `/api/support/ticket/{id}/resolve` | Resolve ticket | 🔐 Admin |

**Full API Documentation:** [REST_API_DOCUMENTATION.md](REST_API_DOCUMENTATION.md)

## 🗄️ Database Schema

### Tables
- **users** - User accounts with profiles
- **roles** - User roles (USER, ADMIN, MODERATOR)
- **user_roles** - Many-to-many junction table
- **support_tickets** - Support ticket management
- **password_reset_tokens** - Password reset tokens

### Key Features
- Foreign key constraints with cascade rules
- Indexes on frequently queried columns
- Audit fields (created_date, updated_date, created_by, updated_by)
- Auto-generated IDs and unique tokens
- Enum types for status and priority

See [ENTITY_DOCUMENTATION.md](ENTITY_DOCUMENTATION.md) for complete schema details.

## 🎨 Frontend Pages

### 1. index.html - Landing Page
- Features overview
- Call-to-action buttons
- Navigation to other pages

### 2. login.html - User Login
- Username/email authentication
- Remember me functionality
- Social login options (UI ready)
- Forgot password link

### 3. sign-up.html - User Registration
- Full user profile form
- Password confirmation
- Mobile number validation
- Terms acceptance

### 4. forgot-password.html - Password Reset
- Email-based token request
- Captcha validation (frontend)
- Success modal
- Token expiry tracking

### 5. support.html - Support Tickets
- Anonymous ticket creation
- Priority selection
- Rich message input
- Ticket number tracking

## 🔐 Security Features

### Authentication & Authorization
- JWT-based token authentication
- Role-based access control (RBAC)
- Method-level security annotations
- Secure password hashing (BCrypt)

### Account Protection
- Account lockout after 5 failed login attempts
- Password strength validation
- Email uniqueness enforcement
- Username uniqueness enforcement

### Password Reset Security
- Time-limited tokens (24 hours)
- One-time use enforcement
- Rate limiting (max 3 requests/hour)
- IP address tracking
- User agent tracking
- Automatic token cleanup

### Data Protection
- CORS configuration
- SQL injection prevention (JPA)
- XSS protection (validation)
- Input validation on all endpoints
- Global exception handling

## 🧪 Testing

### Manual Testing
Use the provided cURL examples in [QUICK_START.md](QUICK_START.md)

### API Testing Tools
- **Postman** - Import and test endpoints
- **cURL** - Command-line testing
- **Browser DevTools** - Frontend debugging

### Test Checklist
- [ ] User registration
- [ ] User login
- [ ] Password reset flow
- [ ] Support ticket creation
- [ ] Admin operations
- [ ] Token validation
- [ ] Account lockout

## 🤝 Contributing

Contributions are welcome! Please follow these guidelines:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

### Development Guidelines
- Follow Java coding conventions
- Write meaningful commit messages
- Add documentation for new features
- Test thoroughly before submitting
- Update relevant documentation

## 📄 License

This project is licensed under the [MIT License](LICENSE).

## 🙏 Acknowledgements

- **[Feather Icons](https://feathericons.com/)** - Beautiful icon set
- **[Font Awesome](https://fontawesome.com/)** - Comprehensive icon library
- **[Spring Boot](https://spring.io/projects/spring-boot)** - Application framework
- **[Lombok](https://projectlombok.org/)** - Boilerplate reduction
- **Original Project**: Based on [Personal Finance Tracker](https://github.com/neeraj542/Personal-Finance-Tracker)

## 🆘 Support

### Getting Help

**Documentation:**
- � Check the [Complete Documentation](#-complete-documentation) section above
- 🔍 Search for your issue in existing documentation
- 📚 Review troubleshooting sections

**Technical Support:**
- 📧 **Email:** rr2258@srmist.edu.in
- 🐛 **GitHub Issues:** [Report Bugs](../../issues)
- 💬 **Discussions:** [Ask Questions](../../discussions)
- 📱 **Phone:** +91 96264 49078 (Business hours)

**Response Time:** 24-48 hours for email, 2-3 business days for GitHub issues

---

## 📞 Contact

**Developer Information:**
- 👨‍💻 **Developer:** Raghul R - Senior Java Developer
- 📧 **Email:** rr2258@srmist.edu.in
- 📱 **Phone:** +91 96264 49078
- 🌐 **Original Concept:** [@51xneeraj on X](https://twitter.com/51xneeraj)

## � For Clients

### What You'll Receive

When you purchase this project, you get:

✅ **Complete Source Code** - All application files and resources  
✅ **GitHub Repository Access** - Clone, fork, and track updates  
✅ **15+ Documentation Files** - Setup, API, security, architecture guides  
✅ **Automated Setup Scripts** - One-click installation for Windows & macOS  
✅ **Production-Ready Code** - Tested, secure, and well-architected  
✅ **Lifetime Access** - No recurring fees or subscriptions  
✅ **Full Customization Rights** - Modify and rebrand as needed  
✅ **Commercial Use License** - Use in your business freely  

### Installation Support

We provide comprehensive guides for:

- ✅ Windows 10/11 setup
- ✅ macOS setup (Intel & Apple Silicon)
- ✅ Linux setup (Ubuntu, CentOS)
- ✅ Database configuration
- ✅ Email service setup
- ✅ Production deployment
- ✅ Common troubleshooting

### Perfect For

- 💼 **Small Business** - Ready-to-use finance management
- 🚀 **Startups** - Foundation for SaaS product
- 👨‍💻 **Developers** - Learn Spring Boot architecture
- 🎓 **Students** - Portfolio project
- 💰 **Freelancers** - Base for client projects

### Success Checklist

After purchase, you can:

- [ ] Clone the repository to your computer
- [ ] Install dependencies (Java, MySQL)
- [ ] Configure database settings
- [ ] Run the application locally
- [ ] Create user accounts and test features
- [ ] Customize branding and features
- [ ] Deploy to production server
- [ ] Receive support for setup issues

**Average Setup Time:** 15-30 minutes with our guides

---

## 🎯 Next Steps

### After Installation

1. **Explore Features** - Test all functionality
2. **Read Documentation** - Understand the architecture
3. **Customize** - Add your branding and features
4. **Deploy** - Follow production deployment guide
5. **Get Support** - We're here to help!

### Planned Features (Roadmap)

**v1.1 (Coming Soon):**
- [ ] Email verification on signup
- [ ] Two-factor authentication (2FA)
- [ ] Enhanced transaction reports
- [ ] Budget planning module

**v2.0 (Future):**
- [ ] Mobile app (React Native)
- [ ] Bank account integration
- [ ] Cryptocurrency tracking
- [ ] Multi-language support

## 🚀 Production Deployment

Before deploying to production:

1. **Update Configuration**
   - Change all default passwords
   - Generate secure JWT secret (256+ bits)
   - Use environment variables for sensitive data
   - Set `spring.jpa.hibernate.ddl-auto=validate`

2. **Enable HTTPS**
   - Obtain SSL certificate
   - Configure Spring Security for HTTPS
   - Redirect HTTP to HTTPS

3. **Database Optimization**
   - Use connection pooling
   - Enable query caching
   - Regular backups
   - Monitor slow queries

4. **Monitoring**
   - Enable Spring Boot Actuator
   - Set up application monitoring
   - Configure logging aggregation
   - Set up alerts

5. **Performance**
   - Enable compression
   - Configure caching
   - Optimize database queries
   - Load testing

---

**Enjoy managing your finances with Finance Tracker!** 💰✨

**Built with ❤️ using Spring Boot 3, JWT, MySQL, and modern web technologies.**
