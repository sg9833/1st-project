# Visual Form Validation Guide

## 🎨 Password Strength Indicator

### Weak Password (Score: 0-59%)
```
┌────────────────────────────────────────┐
│ Password: abc123                        │
├────────────────────────────────────────┤
│ [████████████░░░░░░░░░░░░░░░░░░] 33%  │
│ ⚠️ Weak                                 │
│ Password must contain:                  │
│ • At least 8 characters                 │
│ • One uppercase letter                  │
│ • One special character                 │
└────────────────────────────────────────┘
```

### Medium Password (Score: 60-79%)
```
┌────────────────────────────────────────┐
│ Password: Abc123456                     │
├────────────────────────────────────────┤
│ [████████████████████░░░░░░░░░░] 66%  │
│ 🟠 Medium                               │
│ Password must contain:                  │
│ • One special character                 │
└────────────────────────────────────────┘
```

### Strong Password (Score: 80-100%)
```
┌────────────────────────────────────────┐
│ Password: SecurePass123!                │
├────────────────────────────────────────┤
│ [████████████████████████████████] 100%│
│ ✅ Strong                               │
│ Password is strong                      │
└────────────────────────────────────────┘
```

## 📧 Email Validation

### Invalid Email
```
┌────────────────────────────────────────┐
│ Email Address *                         │
├────────────────────────────────────────┤
│ user@invalid                            │  ← Red border
├────────────────────────────────────────┤
│ ❌ Please enter a valid email address  │  ← Red error message
└────────────────────────────────────────┘
```

### Valid Email
```
┌────────────────────────────────────────┐
│ Email Address *                         │
├────────────────────────────────────────┤
│ user@example.com                        │  ← Green border
└────────────────────────────────────────┘
```

## 🔐 Password Match Validation

### Passwords Don't Match
```
┌────────────────────────────────────────┐
│ Password *                              │
│ SecurePass123!                          │  ← Green (valid)
├────────────────────────────────────────┤
│ Confirm Password *                      │
│ SecurePass123                           │  ← Red border
├────────────────────────────────────────┤
│ ❌ Passwords do not match              │
└────────────────────────────────────────┘
```

### Passwords Match
```
┌────────────────────────────────────────┐
│ Password *                              │
│ SecurePass123!                          │  ← Green
├────────────────────────────────────────┤
│ Confirm Password *                      │
│ SecurePass123!                          │  ← Green
├────────────────────────────────────────┤
│ ✅ Passwords match                      │
└────────────────────────────────────────┘
```

## 📱 Mobile Number Validation

### Invalid Mobile
```
┌────────────────────────────────────────┐
│ Mobile Number *                         │
├────────────────────────────────────────┤
│ 123                                     │  ← Red border
├────────────────────────────────────────┤
│ ❌ Please enter a valid 10-digit       │
│    mobile number                        │
└────────────────────────────────────────┘
```

### Valid Mobile
```
┌────────────────────────────────────────┐
│ Mobile Number *                         │
├────────────────────────────────────────┤
│ +91 9626449078                          │  ← Green border
└────────────────────────────────────────┘
```

## 📝 Character Counter (Support Form)

### Normal (0-70% capacity)
```
┌────────────────────────────────────────┐
│ Message *                               │
├────────────────────────────────────────┤
│ I need help with my account...         │
│                                         │
│                                         │
├────────────────────────────────────────┤
│ 125 / 2000 characters                   │  ← Grey text
└────────────────────────────────────────┘
```

### Warning (70-90% capacity)
```
┌────────────────────────────────────────┐
│ Message *                               │
├────────────────────────────────────────┤
│ [Long message text...]                  │
│                                         │
│                                         │
├────────────────────────────────────────┤
│ 1450 / 2000 characters                  │  ← Orange text
└────────────────────────────────────────┘
```

### Critical (90-100% capacity)
```
┌────────────────────────────────────────┐
│ Message *                               │
├────────────────────────────────────────┤
│ [Very long message text...]             │
│                                         │
│                                         │
├────────────────────────────────────────┤
│ 1950 / 2000 characters                  │  ← Red text
└────────────────────────────────────────┘
```

## 🤖 Captcha Validation

### Captcha Display
```
┌────────────────────────────────────────┐
│ Security Check *                        │
├────────────────────────────────────────┤
│ ┌─────────────┐  ┌──────────┐  ┌─────┐│
│ │  7 + 3 = ?  │  │ [Answer] │  │ 🔄  ││
│ └─────────────┘  └──────────┘  └─────┘│
└────────────────────────────────────────┘
```

### Incorrect Answer
```
┌────────────────────────────────────────┐
│ Security Check *                        │
├────────────────────────────────────────┤
│ ┌─────────────┐  ┌──────────┐  ┌─────┐│
│ │  7 + 3 = ?  │  │    9     │  │ 🔄  ││  ← Red border
│ └─────────────┘  └──────────┘  └─────┘│
├────────────────────────────────────────┤
│ ❌ Incorrect answer. Please try again. │
└────────────────────────────────────────┘
```

## 🔘 Submit Button States

### Disabled (Form Invalid)
```
┌────────────────────────────────────────┐
│        [🚫 Sign In]                     │  ← Grey, not clickable
└────────────────────────────────────────┘
Opacity: 0.6
Cursor: not-allowed
```

### Enabled (Form Valid)
```
┌────────────────────────────────────────┐
│        [✓ Sign In]                      │  ← Blue, clickable
└────────────────────────────────────────┘
Opacity: 1.0
Cursor: pointer
```

### Loading State
```
┌────────────────────────────────────────┐
│        [⏳ Processing...]               │  ← Blue with spinner
└────────────────────────────────────────┘
Spinner animation
Button disabled
```

## 📢 Notification Toast Messages

### Success Toast
```
┌────────────────────────────────────────┐
│ ✅  Login successful! Redirecting...   │ [×]
├────────────────────────────────────────┤
│ ████████░░░░░░░░░░░░░░░░░░░░░░░░░░ 30%│  ← Auto-dismiss timer
└────────────────────────────────────────┘
Position: Top-right
Color: Green left border
Duration: 5 seconds
```

### Error Toast
```
┌────────────────────────────────────────┐
│ ❌  Login failed. Invalid credentials  │ [×]
├────────────────────────────────────────┤
│ ████████████████░░░░░░░░░░░░░░░░░ 60% │
└────────────────────────────────────────┘
Position: Top-right
Color: Red left border
Duration: 5 seconds
```

### Warning Toast
```
┌────────────────────────────────────────┐
│ ⚠️  Session will expire in 5 minutes   │ [×]
├────────────────────────────────────────┤
│ ████████████████████████░░░░░░░░░ 80% │
└────────────────────────────────────────┘
Position: Top-right
Color: Orange left border
Duration: 5 seconds
```

### Info Toast
```
┌────────────────────────────────────────┐
│ ℹ️  Password reset link sent to email  │ [×]
├────────────────────────────────────────┤
│ ████████████████████████████████░ 90% │
└────────────────────────────────────────┘
Position: Top-right
Color: Blue left border
Duration: 5 seconds
```

## 📋 Alert Messages (In-Form)

### Error Alert
```
┌────────────────────────────────────────┐
│ ❌ Registration failed. Please fix:    │
│ • Email: Email already exists          │
│ • Username: Username already taken     │
│ • Password: Password too weak          │
└────────────────────────────────────────┘
Background: #fff5f5 (light red)
Border-left: 4px solid #e74c3c (red)
```

### Success Alert
```
┌────────────────────────────────────────┐
│ ✅ Ticket created successfully!        │
│ Your ticket number is: TKT-1699123456  │
│ We'll respond within 24 hours.         │
└────────────────────────────────────────┘
Background: #f0fff4 (light green)
Border-left: 4px solid #27ae60 (green)
```

## 🎭 Field Animations

### Shake Animation (Error)
```
Field position over time:
→ ← → ← → ← → ← →
0ms  50ms  100ms  150ms  200ms

Amplitude: ±5px
Duration: 300ms
Easing: ease-in-out
```

### Slide Down (Error Message)
```
Error message appearance:
↓ ↓ ↓ ↓ ↓
Opacity: 0 → 1
Transform: translateY(-10px) → translateY(0)
Duration: 300ms
```

### Spinner (Loading)
```
Button icon rotation:
⟲ ⟲ ⟲ ⟲ ⟲
0° → 90° → 180° → 270° → 360°
Duration: 1s
Loop: Infinite
```

## 🎨 Color Palette

### Status Colors
```
Success:  #27ae60 (Green)
Error:    #e74c3c (Red)
Warning:  #f39c12 (Orange)
Info:     #3498db (Blue)
```

### Background Colors
```
Success BG:  #f0fff4 (Light green)
Error BG:    #fff5f5 (Light red)
Warning BG:  #fff9e6 (Light orange)
Info BG:     #ebf5fb (Light blue)
```

### Text Colors
```
Primary:   #2c3e50 (Dark grey)
Secondary: #7f8c8d (Medium grey)
Disabled:  #95a5a6 (Light grey)
```

## 📐 Form Layout Examples

### Login Form (Desktop)
```
┌─────────────────────────────────────────────────┐
│              Welcome Back                        │
│      Sign in to your Finance Tracker account    │
│                                                  │
│  Username or Email *                            │
│  [________________________]                      │
│                                                  │
│  Password *                           [👁]       │
│  [________________________]                      │
│                                                  │
│  □ Remember me for 30 days                      │
│                                                  │
│  [        Sign In        ]                      │
│                                                  │
│  ─────────── or ───────────                     │
│                                                  │
│  [    Sign in with Google    ]                  │
│  [   Sign in with Facebook   ]                  │
└─────────────────────────────────────────────────┘
```

### Sign-Up Form (Desktop)
```
┌─────────────────────────────────────────────────┐
│           Create Your Account                    │
│        Fill in your details to get started      │
│                                                  │
│  Full Name *         Email Address *            │
│  [___________]       [___________]              │
│                                                  │
│  Mobile Number *     Username *                 │
│  [___________]       [___________]              │
│                                                  │
│  Password *                            [👁]      │
│  [________________________]                      │
│  [████████████████░░░░░░░░] 66% Medium          │
│                                                  │
│  Confirm Password *                    [👁]      │
│  [________________________]                      │
│                                                  │
│  □ I agree to Terms & Privacy Policy            │
│                                                  │
│  [      Create Account      ]                   │
└─────────────────────────────────────────────────┘
```

### Support Form (Mobile)
```
┌─────────────────────────┐
│   Send us a message     │
│                         │
│  Full Name *            │
│  [___________________]  │
│                         │
│  Email Address *        │
│  [___________________]  │
│                         │
│  Subject *              │
│  [___________________]  │
│  Min 5 characters       │
│                         │
│  Priority Level         │
│  [Medium ▼]            │
│                         │
│  Message *              │
│  [___________________]  │
│  [                   ]  │
│  [                   ]  │
│  125 / 2000 characters  │
│                         │
│  □ I agree to Terms     │
│                         │
│  [ Send Message ]       │
└─────────────────────────┘
```

## 🎬 User Interaction Flow

### Complete Sign-Up Flow
```
1. User enters full name
   → Validates on blur
   → Shows green checkmark

2. User enters email
   → Validates on blur
   → Shows error if invalid
   → Shows green if valid

3. User enters mobile
   → Validates on blur
   → Shows error if invalid

4. User enters username
   → Validates on blur
   → Checks pattern

5. User enters password
   → Strength indicator updates in real-time
   → Weak → Medium → Strong
   → Shows requirements list

6. User enters confirm password
   → Validates match in real-time
   → Shows error if mismatch
   → Shows green if match

7. User checks Terms checkbox
   → Submit button enables

8. User clicks Submit
   → Button shows spinner
   → "Creating Account..."
   → API call

9. Success
   → Green toast notification
   → "Account created!"
   → Redirect to login

   OR Error
   → Red alert message
   → Field-specific errors highlighted
   → Focus first error field
```

---

**All visual elements are production-ready and fully responsive!** 🎨
