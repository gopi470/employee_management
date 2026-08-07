# LusailGSS Employee & Fleet Management Portal

A production-quality multi-platform Flutter mobile application designed for enterprise employee tracking, fleet logistics, driver trip management, HR administration, accounts payroll, and executive management.

---

## 🚀 Tech Stack & Architecture

### **Core Technologies**
- **Framework**: Flutter (Latest Stable)
- **Language**: Dart
- **Design System**: Material 3 (Google Material Design System)
- **Architecture**: Feature-First Scalable Architecture

### **Routing & Navigation**
- **GoRouter**: Declarative URL-based routing & navigation shell

### **State Management (Planned Phase 2)**
- **Riverpod**: Reactive state management & dependency injection

### **Networking & Models (Planned Phase 3)**
- **Dio**: HTTP networking client with interceptors
- **Freezed & json_serializable**: Immutable data models and code generation

### **Responsive UI & Typography**
- **flutter_screenutil**: Screen adaptation & responsive layout geometry
- **google_fonts**: Inter typography system

### **Charts & UI Widgets**
- **fl_chart**: Financial & operational analytics graphs
- **table_calendar**: Shift scheduling & attendance calendar views
- **badges**: Status indicators and notification count badges

---

## 👥 User Roles & Access Matrix

| Role | Key Capabilities |
|---|---|
| 👷 **Employee** | Attendance Check-In/Out (GPS stamp), Leave Applications, Daily Work Logs, Uniform Requests |
| 🚚 **Driver** | Assigned Trips, Active Trip Execution, Fuel Refill Claims, Daily Vehicle Inspections, Breakdown Reports |
| 👔 **HR Manager** | HR Dashboard, Employee Directory, Leave Approvals, Live GPS Attendance Tracker, Work/Trip Assignments |
| 💳 **Accounts Officer** | Accounts Dashboard, Fuel Claim Approvals, Vehicle Repair Approvals, Monthly Payroll & Payslip Generation |
| 🔑 **Super Admin** | System Master Configuration (Leave policies, Vehicle checklist items, Categories), Broadcast Notifications |

---

## 📁 Feature-First Directory Structure

```
lib/
├── main.dart                          # App Entrypoint & Navigation Shell
├── core/
│   ├── constants/                     # Color palette, Role Enums, App Constants
│   ├── theme/                         # Material 3 Light & Dark Theme Data
│   └── routing/                       # Route paths & GoRouter configuration
├── shared/
│   ├── dummy_data/                    # Rich offline mock data engine
│   └── widgets/                       # Reusable buttons, cards, text fields, badges
└── features/
    ├── auth/                          # Splash, Login (with live Role Switcher), Password Reset
    ├── dashboard/                     # Role-adaptive Dashboards (Employee, Driver, HR, Accounts, Admin)
    ├── attendance/                    # Digital clock check-in/out & monthly history
    ├── leave/                         # Apply leave form & history tracking
    ├── uniform/                       # Uniform & equipment replacement request
    ├── driver/                        # Trips, fuel refill, vehicle inspection checklist
    ├── hr/                            # Employee directory & leave approval portal
    ├── accounts/                      # Financial claim approvals & payroll calculation
    ├── admin/                         # Master system config & broadcast dispatcher
    ├── notifications/                 # Notifications inbox
    └── profile/                       # User profile & app settings
```

---

## 🗺️ Project Roadmap & Phased Rollout

- [x] **Phase 1: UI ONLY (Complete)** — Flutter, GoRouter, Material 3, ScreenUtil, Google Fonts, and rich offline mock data.
- [ ] **Phase 2: State Management Integration** — Riverpod state providers & reactive UI bindings.
- [ ] **Phase 3: Backend Integration** — Dio HTTP client, Freezed models, live REST API integration.
- [ ] **Phase 4: Advanced Services & Production Deployment** — Auth token storage, GPS location tracking, FCM Push Notifications, Image Uploads.

---

## 🛠️ Getting Started

1. **Clone the repository**:
   ```bash
   git clone https://github.com/gopi470/employee_management.git
   cd employee_management
   ```

2. **Install dependencies**:
   ```bash
   flutter pub get
   ```

3. **Run the application**:
   ```bash
   flutter run
   ```

---

## 📄 License
Private Corporate Project — All Rights Reserved © Lusail General Services.
