# LusailGSS Employee & Fleet Management Mobile App — Extended Documentation (READMEext.md)

---

## 📌 Executive Overview

**LusailGSS Employee & Fleet Management Portal** is a production-grade enterprise mobility solution engineered for **Lusail General Services**. The app streamlines workforce management, operational field tracking, driver trip execution, vehicle inspection & maintenance, fuel expense reimbursement, HR administration, accounts payroll, and executive decision-making.

---

## 🛠️ Complete Tech Stack & Tools

### **1. Core Platform & Runtime**
- **Framework**: Flutter (Latest Stable SDK `^3.12.2`)
- **Language**: Dart (Sound Null Safety)
- **Target Platforms**: Android, iOS, Windows Desktop, macOS Desktop, Linux, Web (Progressive Web App)

### **2. UI & Design System**
- **Design System**: Material 3 (Google Material Design 3 Specification)
- **Responsive Layout**: `flutter_screenutil` (Dynamic scale for phones, tablets & desktop viewports)
- **Typography**: `google_fonts` (`Inter` font family with tailored weight hierarchies)
- **Icons**: Material Symbols (`Icons.*`) & Cupertino Icons
- **Status & Indicators**: Custom `AppStatusBadge` & `badges` package

### **3. Navigation & Routing**
- **GoRouter**: Declarative URL-based routing with nested route shells, dynamic parameters, and path guards.

### **4. State Management (Planned Phase 2)**
- **Riverpod**: Compile-safe reactive state management, state notifier providers, and dependency injection.

### **5. Networking & Data Serialization (Planned Phase 3)**
- **Dio**: Advanced HTTP client with global request/response interceptors, header management, and retry policies.
- **Freezed & json_serializable**: Immutable Dart models with copyWith, equality checks, and auto JSON parsing.

### **6. Field & Hardware Integrations (Planned Phase 4)**
- **GPS Location**: Live geolocation stamping for check-ins and driver route tracking.
- **Camera & Storage**: Fuel receipt snapping and vehicle breakdown damage photo uploads.
- **Notifications**: Firebase Cloud Messaging (FCM) broadcast dispatcher and local alert inbox.

---

## 👥 Comprehensive User Roles & Capability Matrix

```
                          ┌──────────────────────────┐
                          │   Super Administrator    │
                          └────────────┬─────────────┘
                                       │
         ┌─────────────────────────────┼─────────────────────────────┐
         ▼                             ▼                             ▼
┌──────────────────┐          ┌──────────────────┐          ┌──────────────────┐
│    HR Manager    │          │ Finance Officer  │          │    Logistics     │
└────────┬─────────┘          └────────┬─────────┘          └────────┬─────────┘
         │                             │                             │
         ▼                             ▼                             ▼
┌──────────────────┐          ┌──────────────────┐          ┌──────────────────┐
│ Office Employee  │          │ Accounts Approver│          │ Fleet Driver     │
└──────────────────┘          └──────────────────┘          └──────────────────┘
```

| User Role | Dashboard Type | Key Capabilities & Screen Scope |
|---|---|---|
| 👷 **General Employee** | `EmployeeDashboard` | Check-In / Check-Out with GPS stamp, View Attendance History, Apply for Leave, Submit Daily Work Logs, Request Uniforms/Tools, Profile Settings. |
| 🚚 **Fleet Driver** | `DriverDashboard` | View Assigned Trips, Start/End Trip Execution, Record Fuel Refills & Upload Receipts, Complete Daily Vehicle Safety Checklist, Submit Breakdown Reports. |
| 👔 **HR Manager** | `HrDashboard` | HR Overview Metrics, Manage Employee Directory (Add/Edit Staff), Approve/Reject Leaves, HR Attendance Map, Assign Work & Trips, Review Vehicle Inspections. |
| 💳 **Accounts Officer** | `AccountsDashboard` | Accounts Overview Metrics, Approve/Reject Fuel Reimbursements, Approve Repair Costs, Process Monthly Payroll, Generate & View Salary Slips. |
| 🔑 **Super Admin** | `AdminDashboard` | System Operational Overview, Configure Employee Categories & Roles, Define Leave Policies, Edit Vehicle Inspection Checklists, Send Broadcast Announcements. |

---

## 📂 Feature-First Scalable Project Architecture

```
d:\repos\employee_management\lib\
├── main.dart                          # Application entrypoint & role-based bottom nav shell
├── core/
│   ├── constants/
│   │   ├── app_colors.dart            # Material 3 Corporate Palette (Navy #1A365D, Teal #0D9488, Slate)
│   │   └── app_constants.dart         # Role Enums, App Title, Border Radii, Layout Dimensions
│   ├── theme/
│   │   └── app_theme.dart             # M3 Light & Dark ThemeData with GoogleFonts Inter
│   ├── utils/                         # Date/Time formatters and helper extensions
│   └── routing/                       # GoRouter route paths and navigation definitions
├── shared/
│   ├── dummy_data/
│   │   └── mock_data.dart             # Offline mock data engine (Mock Users, Trips, Attendance, Leaves)
│   └── widgets/
│       ├── app_buttons.dart           # AppPrimaryButton & AppSecondaryButton
│       ├── app_cards.dart             # AppStatCard & AppStatusBadge
│       └── app_text_field.dart        # Standardized corporate AppTextField
└── features/
    ├── auth/                          # Splash Screen, Login Screen (with Live Role Switcher)
    ├── dashboard/                     # Employee, Driver, HR, Accounts, and Admin Dashboards
    ├── attendance/                    # Digital clock check-in/out & monthly history list
    ├── leave/                         # Leave application form & request history
    ├── uniform/                       # Uniform replacement & equipment request screen
    ├── driver/                        # Fuel refill claim & daily vehicle safety checklist
    ├── hr/                            # Employee directory screen with search/filter
    ├── accounts/                      # Monthly payroll processing & salary slip breakdowns
    ├── admin/                         # System master configuration & broadcast dispatcher
    ├── notifications/                 # Notifications inbox screen
    └── profile/                       # User profile & app settings
```

---

## 🗺️ Extended 4-Phase Implementation Roadmap

### **Phase 1: UI & Design System (COMPLETED ✅)**
- [x] Feature-first directory structure established.
- [x] Material 3 corporate design system (Light & Dark themes, Google Fonts Inter).
- [x] Offline `MockData` engine for user profiles, trips, attendance, leaves, fuel claims.
- [x] Shared widget library (`AppPrimaryButton`, `AppStatCard`, `AppStatusBadge`, `AppTextField`).
- [x] Live UI Mode / Role Switcher dropdown integrated into Login Screen.
- [x] 10+ Complete screens implemented (Dashboards, Attendance, Leave, Driver Trips, Fuel, Inspection, HR Directory, Payroll, Notifications, Profile).

### **Phase 2: State Management Integration (PLANNED ⏳)**
- [ ] Implement Riverpod `StateNotifierProvider` for global user auth state & current role switching.
- [ ] Connect reactive UI bindings to mock data repositories.
- [ ] Add interactive form validators (Login, Leave application, Fuel amount, Inspection items).

### **Phase 3: Backend & Data Models (PLANNED ⏳)**
- [ ] Setup `Dio` networking client with environment config (`baseUrl`, timeout, auth headers).
- [ ] Define Freezed data models (`UserModel`, `TripModel`, `LeaveRequestModel`, `PayrollModel`).
- [ ] Generate JSON serialization code via `build_runner`.

### **Phase 4: Hardware & Production Release (PLANNED ⏳)**
- [ ] Geolocation integration for live attendance GPS stamping and map rendering.
- [ ] Firebase Cloud Messaging (FCM) integration for push notification alerts.
- [ ] Camera plugin integration for scanning fuel receipts and breakdown photos.
- [ ] Production build compilation (Android APK/AAB, iOS IPA, Web bundle).

---

## 💻 Local Execution & Development Commands

```bash
# Clone the repository
git clone https://github.com/gopi470/employee_management.git
cd employee_management

# Install Flutter dependencies
flutter pub get

# Run static analysis check
flutter analyze

# Run unit tests
flutter test

# Launch on connected device (e.g. Chrome Web or Android Emulator)
flutter run -d chrome
```

---

## 📜 Version & Commit Log
- **Initial Setup**: Baseline Flutter multi-platform repository setup.
- **Phase 1 UI Release (`f311c16`)**: Feature-first architecture, M3 corporate theme, role dashboards, and complete UI screens.
- **Documentation Update (`cdfcd22`)**: Standardized `README.md` with core tech stack & user matrix.
- **Extended Specs (`READMEext.md`)**: Comprehensive technical architecture, role workflow diagrams, and expanded roadmap.

---

*Corporate Documentation — Lusail General Services (LusailGSS) © 2026. Confidential & Proprietary.*
