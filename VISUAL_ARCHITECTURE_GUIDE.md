# 🎨 Visual Architecture Guide - script.js Enhancements

## 📐 System Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                       USER INTERFACE                             │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│  ┌────────────┐  ┌──────────────┐  ┌────────────┐             │
│  │ Navigation │  │ User Greeting│  │  Logout    │             │
│  │  Updated   │  │   Dynamic    │  │  Button    │             │
│  └─────┬──────┘  └──────┬───────┘  └─────┬──────┘             │
│        │                │                  │                     │
│        └────────────────┴──────────────────┘                     │
│                         │                                        │
│              ┌──────────▼──────────┐                            │
│              │  script.js Enhanced │                            │
│              │  Authentication UI  │                            │
│              └──────────┬──────────┘                            │
│                         │                                        │
│        ┌────────────────┼────────────────┐                     │
│        │                │                │                      │
│   ┌────▼─────┐   ┌─────▼──────┐   ┌────▼──────┐              │
│   │ Profile  │   │  Support   │   │   Toast   │              │
│   │   Mgmt   │   │  Tickets   │   │ Notific.  │              │
│   └──────────┘   └────────────┘   └───────────┘              │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
                         │
                         │ API Calls
                         │
┌─────────────────────────▼───────────────────────────────────────┐
│                      API SERVICE LAYER                           │
├─────────────────────────────────────────────────────────────────┤
│                                                                  │
│   ┌──────────────┐   ┌──────────────┐   ┌──────────────┐      │
│   │ apiService.js│   │   auth.js    │   │ UserManager  │      │
│   │              │   │              │   │              │      │
│   │ • user API   │   │ • AuthMgr    │   │ • getUser()  │      │
│   │ • support API│   │ • isAuth()   │   │ • updateUser │      │
│   └──────────────┘   └──────────────┘   └──────────────┘      │
│                                                                  │
└─────────────────────────────────────────────────────────────────┘
```

---

## 🔄 Feature Flow Diagrams

### 1. Authentication Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                     AUTHENTICATION FLOW                           │
└──────────────────────────────────────────────────────────────────┘

    User Opens Page
         │
         ▼
    DOMContentLoaded
         │
         ▼
┌──────────────────────┐
│updateNavigationForAuth│
└──────────┬───────────┘
           │
           ├──────────► Check AuthManager.isAuthenticated()
           │
    ┌──────┴──────┐
    │             │
    ▼             ▼
Logged In    Logged Out
    │             │
    ▼             ▼
┌───────────┐  ┌─────────────┐
│Show:      │  │Show:        │
│• Greeting │  │• Login Link │
│• Logout   │  │• Signup Link│
│• Profile  │  └─────────────┘
└───────────┘
    │
    ▼
displayUserInfo(user)
    │
    ▼
┌────────────────────┐
│ Render User Card   │
│ • Avatar           │
│ • Details          │
│ • Action Buttons   │
└────────────────────┘
```

### 2. Profile Update Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                     PROFILE UPDATE FLOW                           │
└──────────────────────────────────────────────────────────────────┘

    User Clicks "Edit Profile"
           │
           ▼
    openEditProfile()
           │
           ├──────────► Get UserManager.getUser()
           │
           ▼
    ┌──────────────┐
    │ Create Modal │
    │ • Form       │
    │ • Pre-fill   │
    └──────┬───────┘
           │
           ▼
    User Edits & Submits
           │
           ▼
    handleProfileUpdate()
           │
           ├──────────► Validate Form Data
           │
           ├──────────► Show Loading State
           │                 (Button Spinner)
           │
           ▼
    apiService.user.updateProfile()
           │
    ┌──────┴───────┐
    │              │
    ▼              ▼
 Success        Error
    │              │
    ▼              ▼
┌───────┐    ┌─────────┐
│Update │    │Show     │
│Local  │    │Error    │
│Data   │    │Toast 🔴 │
└───┬───┘    └─────────┘
    │
    ▼
Show Success Toast 🟢
    │
    ▼
Refresh displayUserInfo()
    │
    ▼
Close Modal
```

### 3. Support Tickets Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                    SUPPORT TICKETS FLOW                           │
└──────────────────────────────────────────────────────────────────┘

    Page Contains #support-tickets-container
           │
           ▼
    DOMContentLoaded
           │
           ▼
    Check isAuthenticated()
           │
    ┌──────┴──────┐
    │             │
    ▼             ▼
   Yes           No
    │             │
    │             └──► Do Nothing
    │
    ▼
loadSupportTickets()
    │
    ├──────────► Show Loading Spinner
    │
    ▼
apiService.support.getMyTickets()
    │
    ├───────────┬─────────────┬──────────────┐
    │           │             │              │
    ▼           ▼             ▼              ▼
Success     No Tickets     Error         Network Error
    │           │             │              │
    ▼           ▼             ▼              ▼
┌─────────┐ ┌────────┐  ┌─────────┐   ┌──────────┐
│Display  │ │Show    │  │Show     │   │Show      │
│Table    │ │Empty   │  │Error    │   │Retry     │
│         │ │State   │  │Message  │   │Button    │
└────┬────┘ └────────┘  └─────────┘   └──────────┘
     │
     ▼
User Clicks "View"
     │
     ▼
viewTicketDetails(ticketId)
     │
     ├──────────► Fetch Ticket Details
     │
     ▼
  Create Modal
     │
     ├──────────► Display All Info
     │            • Subject
     │            • Priority Badge
     │            • Status Badge
     │            • Message
     │            • Response
     │
     ▼
  Show Modal
```

### 4. Toast Notification Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                   TOAST NOTIFICATION FLOW                         │
└──────────────────────────────────────────────────────────────────┘

    Any Event Triggers Notification
           │
           ▼
    showToast(message, type, duration)
           │
           ├──────────► Remove Existing Toasts
           │
           ▼
    Create Toast Element
           │
           ├──────────► Set Type-Specific:
           │            • Icon
           │            • Color
           │            • Gradient
           │
           ▼
    ┌─────────────────────────────────┐
    │  Toast Structure                │
    │  ┌─────┬──────────────┬──────┐ │
    │  │Icon │   Message    │ [X]  │ │
    │  └─────┴──────────────┴──────┘ │
    └─────────────────────────────────┘
           │
           ├──────────► Add to DOM
           │
           ├──────────► slideInRight Animation
           │
           ▼
    Wait {duration}ms
           │
           ▼
    slideOutRight Animation
           │
           ▼
    Remove from DOM
```

---

## 🎨 Visual Components

### User Greeting Component

```
┌─────────────────────────────────────────────────┐
│  👤  Welcome, John                              │
│  └─Yellow Gradient Badge in Navigation          │
└─────────────────────────────────────────────────┘
```

### User Info Card

```
┌───────────────────────────────────────────────────────────┐
│                      USER INFO CARD                        │
├───────────────────────────────────────────────────────────┤
│                                                            │
│                      👤                                    │
│                  (Large Avatar)                            │
│                                                            │
│              John Doe                                      │
│                                                            │
│  📧 john.doe@example.com                                  │
│  🆔 @johndoe                                              │
│  📱 +1 234 567 8900                                       │
│  📅 Member since 01/01/2025                               │
│                                                            │
│  ┌──────────────────┐  ┌─────────────────────┐           │
│  │ 📝 Edit Profile  │  │ 🔑 Change Password  │           │
│  └──────────────────┘  └─────────────────────┘           │
│                                                            │
└───────────────────────────────────────────────────────────┘
```

### Support Tickets Table

```
┌─────────────────────────────────────────────────────────────────────────────────┐
│                           MY SUPPORT TICKETS                                     │
├─────────────────────────────────────────────────────────────────────────────────┤
│                                                                                  │
│ ┌────────┬─────────────────┬──────────┬───────────┬─────────────┬─────────┐   │
│ │Ticket #│Subject          │Priority  │Status     │Created      │Actions  │   │
│ ├────────┼─────────────────┼──────────┼───────────┼─────────────┼─────────┤   │
│ │#12345  │Login Issue      │🔴 HIGH   │🔵 OPEN    │03/11/2025   │ 👁️     │   │
│ │#12344  │Payment Problem  │🟡 MEDIUM │🟢 RESOLVED│02/11/2025   │ 👁️     │   │
│ │#12343  │Feature Request  │🟢 LOW    │⚫ CLOSED  │01/11/2025   │ 👁️     │   │
│ └────────┴─────────────────┴──────────┴───────────┴─────────────┴─────────┘   │
│                                                                                  │
└─────────────────────────────────────────────────────────────────────────────────┘
```

### Toast Notifications

```
SUCCESS TOAST (🟢 Green)
┌─────────────────────────────────────┐
│ ✅  Profile updated successfully!   │  [X]
└─────────────────────────────────────┘

ERROR TOAST (🔴 Red)
┌─────────────────────────────────────┐
│ ❌  Failed to load data             │  [X]
└─────────────────────────────────────┘

WARNING TOAST (🟡 Orange)
┌─────────────────────────────────────┐
│ ⚠️  Session expiring soon           │  [X]
└─────────────────────────────────────┘

INFO TOAST (🔵 Blue)
┌─────────────────────────────────────┐
│ ℹ️  Loading ticket details...       │  [X]
└─────────────────────────────────────┘
```

### Edit Profile Modal

```
┌────────────────────────────────────────────────────────────┐
│  📝 Edit Profile                                      [X]   │
├────────────────────────────────────────────────────────────┤
│                                                             │
│  Full Name                                                  │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ John Doe                                             │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│  Email                                                      │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ john.doe@example.com                                 │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│  Mobile                                                     │
│  ┌──────────────────────────────────────────────────────┐ │
│  │ +1 234 567 8900                                      │ │
│  └──────────────────────────────────────────────────────┘ │
│                                                             │
│         ┌──────────┐        ┌──────────────────┐          │
│         │  Cancel  │        │ 💾 Save Changes  │          │
│         └──────────┘        └──────────────────┘          │
│                                                             │
└────────────────────────────────────────────────────────────┘
```

### Ticket Details Modal

```
┌────────────────────────────────────────────────────────────────┐
│  🎫 Ticket #12345                                         [X]  │
├────────────────────────────────────────────────────────────────┤
│                                                                 │
│  Subject:  Login Issue                                          │
│  Priority: 🔴 HIGH                                              │
│  Status:   🔵 OPEN                                              │
│  Created:  03/11/2025                                           │
│                                                                 │
│  ─────────────────────────────────────────────────────────     │
│                                                                 │
│  Message:                                                       │
│  ┌───────────────────────────────────────────────────────┐    │
│  │ I'm unable to login to my account. When I enter my    │    │
│  │ credentials, I get an "Invalid username or password"  │    │
│  │ error. I've tried resetting my password but still     │    │
│  │ cannot access my account.                             │    │
│  └───────────────────────────────────────────────────────┘    │
│                                                                 │
│  Response from Support:                                         │
│  ┌───────────────────────────────────────────────────────┐    │
│  │ We've identified the issue and fixed it. Please try   │    │
│  │ logging in again. If you still face issues, please    │    │
│  │ contact us directly.                                   │    │
│  └───────────────────────────────────────────────────────┘    │
│                                                                 │
│                                      ┌──────────┐              │
│                                      │  Close   │              │
│                                      └──────────┘              │
│                                                                 │
└────────────────────────────────────────────────────────────────┘
```

---

## 🎯 User Interaction Paths

### Path 1: First Time Login

```
1. User logs in
   └─► Redirect to index.html

2. Navigation updates
   ├─► Login/Signup links hidden
   ├─► User greeting appears: "Welcome, John"
   └─► Logout button appears

3. Page shows greeting
   └─► "Good morning, John! 👋"

4. User info card displays
   ├─► Avatar
   ├─► Personal details
   └─► Action buttons

5. User can now:
   ├─► Edit profile
   ├─► Change password
   ├─► View support tickets
   └─► Use all features
```

### Path 2: Edit Profile

```
1. User clicks "Edit Profile"
   └─► Modal opens with pre-filled data

2. User edits fields
   ├─► Full Name
   ├─► Email
   └─► Mobile

3. User clicks "Save Changes"
   ├─► Button shows spinner
   ├─► API call made
   └─► Waiting...

4. Success
   ├─► Green toast: "Profile updated!"
   ├─► Modal closes
   ├─► User info refreshes
   └─► New data displayed

5. Or Error
   ├─► Red toast: "Update failed"
   ├─► Modal stays open
   └─► User can retry
```

### Path 3: View Support Tickets

```
1. Page loads with tickets container
   └─► Tickets start loading

2. Loading spinner appears
   └─► "Loading tickets..."

3. Tickets loaded
   ├─► Table displays
   ├─► Status badges shown
   ├─► Priority badges shown
   └─► View buttons available

4. User clicks "View" on ticket
   └─► Details modal opens

5. Modal shows
   ├─► Ticket number
   ├─► Subject
   ├─► Status & Priority
   ├─► Full message
   └─► Support response

6. User reads & closes
   └─► Returns to tickets list
```

---

## 🎨 Color Coding Guide

### Status Colors
```
🔵 Open        → rgb(23, 162, 184)  → #17a2b8
🟡 In Progress → rgb(255, 193, 7)   → #ffc107
🟢 Resolved    → rgb(40, 167, 69)   → #28a745
⚫ Closed      → rgb(108, 117, 125) → #6c757d
🔴 Pending     → rgb(232, 62, 140)  → #e83e8c
```

### Priority Colors
```
🟢 LOW    → Green  → #28a745
🟡 MEDIUM → Orange → #ffc107
🔴 HIGH   → Red    → #dc3545
```

### Button Colors
```
Primary   → Blue  → #0b0081 (gradient to #1a1a8a)
Secondary → Gray  → #6c757d (gradient to #5a6268)
Success   → Green → #28a745 (gradient to #20c997)
Danger    → Red   → #dc3545 (gradient to #c82333)
```

---

## 📊 State Management

### Authentication States

```
┌──────────────────────────────────────┐
│       AUTHENTICATION STATES           │
├──────────────────────────────────────┤
│                                       │
│  LOGGED OUT                           │
│  • Show: Login, Sign-up               │
│  • Hide: Logout, Greeting, Profile    │
│  • Redirect: Protected pages → Login  │
│                                       │
│  LOGGED IN                            │
│  • Show: Logout, Greeting, Profile    │
│  • Hide: Login, Sign-up               │
│  • Allow: All features                │
│                                       │
│  SESSION EXPIRED                      │
│  • Auto-logout                        │
│  • Toast: "Session expired"           │
│  • Redirect: → Login                  │
│                                       │
└──────────────────────────────────────┘
```

### Modal States

```
┌──────────────────────────────────────┐
│          MODAL STATES                 │
├──────────────────────────────────────┤
│                                       │
│  CLOSED                               │
│  • Modal not in DOM                   │
│  • Page scrollable                    │
│                                       │
│  OPENING                              │
│  • fadeIn animation                   │
│  • Modal slides up                    │
│                                       │
│  OPEN                                 │
│  • Fully visible                      │
│  • Background blurred                 │
│  • Focus trapped                      │
│                                       │
│  LOADING (Form Submit)                │
│  • Button shows spinner               │
│  • Form disabled                      │
│  • Waiting for API                    │
│                                       │
│  CLOSING                              │
│  • slideOut animation                 │
│  • Removing from DOM                  │
│                                       │
└──────────────────────────────────────┘
```

---

## 🔄 Data Flow

```
┌──────────────────────────────────────────────────────────────────┐
│                         DATA FLOW                                 │
└──────────────────────────────────────────────────────────────────┘

UI Component
    │
    ▼
JavaScript Function
    │
    ├──────────► Local State (if needed)
    │
    ▼
API Service Call
    │
    ├──────────► apiService.user.method()
    │            apiService.support.method()
    │
    ▼
HTTP Request → Spring Boot Backend
    │
    ▼
Response Received
    │
    ├──── Success ────► Update Local Storage
    │                   Update UserManager
    │                   Refresh UI
    │                   Show Success Toast 🟢
    │
    └──── Error ──────► Show Error Toast 🔴
                        Keep UI State
                        Allow Retry
```

---

## 📱 Responsive Behavior

### Desktop (≥ 768px)
```
┌────────────────────────────────────────────────────┐
│  Logo    Home  Support  [👤 Welcome, John] Logout  │
└────────────────────────────────────────────────────┘

┌────────────────────────────────────────────────────┐
│  Good morning, John! 👋                             │
│  Welcome back to your Finance Tracker              │
└────────────────────────────────────────────────────┘

┌──────────────────┐  ┌─────────────────────────────┐
│  User Avatar     │  │  Tickets Table (Full Width) │
│  John Doe        │  │  All columns visible        │
│  Details         │  └─────────────────────────────┘
│  [Edit] [Change] │
└──────────────────┘
```

### Mobile (< 768px)
```
┌──────────────────────────┐
│  Logo  [☰]               │
└──────────────────────────┘
       │ Click
       ▼
┌──────────────────────────┐
│  Home                    │
│  Support                 │
│  👤 (icon only)          │
│  Logout                  │
└──────────────────────────┘

┌──────────────────────────┐
│  Good morning, John!     │
│  Welcome back            │
└──────────────────────────┘

┌──────────────────────────┐
│  Avatar                  │
│  John Doe                │
│  Details                 │
│  [Edit Profile]     (full)
│  [Change Password]  (full)
└──────────────────────────┘

┌──────────────────────────┐
│  Tickets (Scroll→)       │
└──────────────────────────┘
```

---

## 🎯 Key Integration Points

```
script.js Enhancement
    │
    ├──► Requires: apiService.js
    │              - apiService.user.updateProfile()
    │              - apiService.user.changePassword()
    │              - apiService.support.getMyTickets()
    │              - apiService.support.getTicketById()
    │
    ├──► Requires: auth.js
    │              - AuthManager.isAuthenticated()
    │              - AuthManager.logout()
    │              - UserManager.getUser()
    │              - UserManager.updateUser()
    │
    ├──► Requires: auth-ui.css
    │              - All styling for new components
    │
    └──► Provides: Enhanced UI Features
                   - Authentication UI
                   - Profile Management
                   - Support Ticket Display
                   - Toast Notifications
```

---

**Version:** 2.0 Visual Guide  
**Last Updated:** November 3, 2025  
✅ **Reference Complete!**
