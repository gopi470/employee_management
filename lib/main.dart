import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/constants/app_constants.dart';
import 'core/providers/auth_provider.dart';
import 'core/providers/settings_provider.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/auth/splash_screen.dart';
import 'features/dashboard/accounts_dashboard.dart';
import 'features/dashboard/admin_dashboard.dart';
import 'features/dashboard/driver_dashboard.dart';
import 'features/dashboard/employee_dashboard.dart';
import 'features/dashboard/hr_dashboard.dart';
import 'features/attendance/attendance_screen.dart';
import 'features/leave/leave_screen.dart';
import 'features/uniform/uniform_screen.dart';
import 'features/driver/fuel_request_screen.dart';
import 'features/driver/vehicle_inspection_screen.dart';
import 'features/hr/employee_directory_screen.dart';
import 'features/accounts/payroll_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/profile/profile_screen.dart';

void main() {
  runApp(
    const ProviderScope(
      child: LusailGSSApp(),
    ),
  );
}

class LusailGSSApp extends ConsumerStatefulWidget {
  const LusailGSSApp({super.key});

  @override
  ConsumerState<LusailGSSApp> createState() => _LusailGSSAppState();
}

class _LusailGSSAppState extends ConsumerState<LusailGSSApp> {
  bool _showSplash = true;
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final settingsState = ref.watch(settingsProvider);

    return MaterialApp(
      title: 'LusailGSS Employee Portal',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingsState.themeMode,
      home: _showSplash
          ? SplashScreen(
              onFinish: () => setState(() => _showSplash = false),
            )
          : !authState.isAuthenticated
              ? const LoginScreen()
              : _buildMainShell(authState.activeRole),
    );
  }

  Widget _buildMainShell(UserRole role) {
    final List<Widget> pages = _getPagesForRole(role);
    final List<BottomNavigationBarItem> navItems = _getNavItemsForRole(role);

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex < pages.length ? _currentIndex : 0,
        children: pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex < navItems.length ? _currentIndex : 0,
        onTap: (index) => setState(() => _currentIndex = index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).primaryColor,
        unselectedItemColor: Colors.grey,
        items: navItems,
      ),
    );
  }

  List<Widget> _getPagesForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return const [
          EmployeeDashboard(),
          AttendanceScreen(),
          LeaveScreen(),
          UniformScreen(),
          ProfileScreen(),
        ];
      case UserRole.driver:
        return const [
          DriverDashboard(),
          AttendanceScreen(),
          FuelRequestScreen(),
          VehicleInspectionScreen(),
          ProfileScreen(),
        ];
      case UserRole.hr:
        return const [
          HrDashboard(),
          EmployeeDirectoryScreen(),
          LeaveScreen(),
          NotificationsScreen(),
          ProfileScreen(),
        ];
      case UserRole.accounts:
        return const [
          AccountsDashboard(),
          PayrollScreen(),
          NotificationsScreen(),
          ProfileScreen(),
        ];
      case UserRole.admin:
        return const [
          AdminDashboard(),
          EmployeeDirectoryScreen(),
          PayrollScreen(),
          ProfileScreen(),
        ];
    }
  }

  List<BottomNavigationBarItem> _getNavItemsForRole(UserRole role) {
    switch (role) {
      case UserRole.employee:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.event_note), label: 'Leave'),
          BottomNavigationBarItem(icon: Icon(Icons.checkroom), label: 'Uniform'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.driver:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.directions_car_outlined), label: 'Trips'),
          BottomNavigationBarItem(icon: Icon(Icons.fingerprint), label: 'Attendance'),
          BottomNavigationBarItem(icon: Icon(Icons.local_gas_station_outlined), label: 'Fuel'),
          BottomNavigationBarItem(icon: Icon(Icons.fact_check_outlined), label: 'Inspection'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.hr:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard_outlined), label: 'HR Home'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Staff'),
          BottomNavigationBarItem(icon: Icon(Icons.event_available), label: 'Leaves'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.accounts:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Accounts'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'Payroll'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_none), label: 'Alerts'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case UserRole.admin:
        return const [
          BottomNavigationBarItem(icon: Icon(Icons.admin_panel_settings_outlined), label: 'Admin'),
          BottomNavigationBarItem(icon: Icon(Icons.people_alt_outlined), label: 'Staff'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'Payroll'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
    }
  }
}
